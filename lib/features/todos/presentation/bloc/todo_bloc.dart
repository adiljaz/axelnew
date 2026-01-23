import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forinterview/features/todos/domain/entities/todo_item.dart';
import 'package:forinterview/features/todos/domain/repositories/todo_repository.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc({required TodoRepository todoRepository})
      : _todoRepository = todoRepository,
        super(const TodoState.initial()) {
    on<TodoLoadRequested>(_onLoadRequested);
    on<TodoRefreshRequested>(_onRefreshRequested);
    on<TodoLoadMoreRequested>(_onLoadMoreRequested);
    on<TodoSearchChanged>(_onSearchChanged);
    on<TodoFavoriteToggled>(_onFavoriteToggled);
  }

  final TodoRepository _todoRepository;

  static const int _pageSize = 20;

  Future<void> _onLoadRequested(
    TodoLoadRequested event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(status: TodoStatus.loading, errorMessage: null));
    final cached = await _todoRepository.loadCachedTodos();
    if (cached.isNotEmpty) {
      emit(state.copyWith(
        status: TodoStatus.ready,
        todos: cached,
        filteredTodos: _applySearch(cached, state.searchQuery),
      ));
    }
    await _fetchPage(page: 0, emit: emit, replace: true);
  }

  Future<void> _onRefreshRequested(
    TodoRefreshRequested event,
    Emitter<TodoState> emit,
  ) async {
    await _fetchPage(page: 0, emit: emit, replace: true);
  }

  Future<void> _onLoadMoreRequested(
    TodoLoadMoreRequested event,
    Emitter<TodoState> emit,
  ) async {
    if (state.hasReachedEnd || state.isLoadingMore) return;
    emit(state.copyWith(isLoadingMore: true));
    await _fetchPage(page: state.page + 1, emit: emit, replace: false);
  }

  Future<void> _onSearchChanged(
    TodoSearchChanged event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(
      searchQuery: event.query,
      filteredTodos: _applySearch(state.todos, event.query),
    ));
  }

  Future<void> _onFavoriteToggled(
    TodoFavoriteToggled event,
    Emitter<TodoState> emit,
  ) async {
    final updated = state.todos.map((todo) {
      if (todo.id == event.todoId) {
        return todo.copyWith(isFavorite: !todo.isFavorite);
      }
      return todo;
    }).toList();
    await _todoRepository.saveTodos(updated);
    emit(state.copyWith(
      todos: updated,
      filteredTodos: _applySearch(updated, state.searchQuery),
    ));
  }

  Future<void> _fetchPage({
    required int page,
    required Emitter<TodoState> emit,
    required bool replace,
  }) async {
    try {
      final items = await _todoRepository.fetchTodos(page: page, limit: _pageSize);
      final merged = replace ? items : [...state.todos, ...items];
      final hasReachedEnd = items.length < _pageSize;
      await _todoRepository.saveTodos(merged);
      emit(state.copyWith(
        status: merged.isEmpty ? TodoStatus.empty : TodoStatus.ready,
        todos: merged,
        filteredTodos: _applySearch(merged, state.searchQuery),
        page: page,
        hasReachedEnd: hasReachedEnd,
        isLoadingMore: false,
      ));
    } catch (e) {
      String errorMessage = 'Failed to load tasks';
      
      if (e.toString().contains('timeout')) {
        errorMessage = 'Network timeout. Please check your connection.';
      } else if (e.toString().contains('SocketException')) {
        errorMessage = 'No internet connection. Please check your network.';
      } else if (e.toString().contains('404')) {
        errorMessage = 'Service not available. Please try again later.';
      } else if (e.toString().contains('500')) {
        errorMessage = 'Server error. Please try again later.';
      }
      
      emit(state.copyWith(
        status: state.todos.isEmpty ? TodoStatus.failure : state.status,
        errorMessage: errorMessage,
        isLoadingMore: false,
      ));
    }
  }

  List<TodoItem> _applySearch(List<TodoItem> source, String query) {
    if (query.isEmpty) return source;
    final lower = query.toLowerCase();
    return source.where((todo) => todo.title.toLowerCase().contains(lower)).toList();
  }
}
