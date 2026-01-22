part of 'todo_bloc.dart';

enum TodoStatus { initial, loading, ready, empty, failure }

class TodoState extends Equatable {
  final TodoStatus status;
  final List<TodoItem> todos;
  final List<TodoItem> filteredTodos;
  final String searchQuery;
  final String? errorMessage;
  final int page;
  final bool hasReachedEnd;
  final bool isLoadingMore;

  const TodoState({
    required this.status,
    required this.todos,
    required this.filteredTodos,
    required this.searchQuery,
    required this.errorMessage,
    required this.page,
    required this.hasReachedEnd,
    required this.isLoadingMore,
  });

  const TodoState.initial()
      : status = TodoStatus.initial,
        todos = const [],
        filteredTodos = const [],
        searchQuery = '',
        errorMessage = null,
        page = 0,
        hasReachedEnd = false,
        isLoadingMore = false;

  TodoState copyWith({
    TodoStatus? status,
    List<TodoItem>? todos,
    List<TodoItem>? filteredTodos,
    String? searchQuery,
    String? errorMessage,
    int? page,
    bool? hasReachedEnd,
    bool? isLoadingMore,
  }) {
    return TodoState(
      status: status ?? this.status,
      todos: todos ?? this.todos,
      filteredTodos: filteredTodos ?? this.filteredTodos,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage,
      page: page ?? this.page,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
        status,
        todos,
        filteredTodos,
        searchQuery,
        errorMessage,
        page,
        hasReachedEnd,
        isLoadingMore,
      ];
}
