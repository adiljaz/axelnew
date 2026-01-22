import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:forinterview/core/storage/hive_service.dart';
import 'package:forinterview/features/todos/data/models/todo_model.dart';
import 'package:forinterview/features/todos/domain/entities/todo_item.dart';
import 'package:forinterview/features/todos/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl(this._hiveService);

  static const _cacheKey = 'todos_cache';
  static const _lastUpdatedKey = 'todos_last_updated';
  final HiveService _hiveService;

  @override
  Future<List<TodoItem>> fetchTodos({required int page, required int limit}) async {
    final start = page * limit;
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/todos?_start=$start&_limit=$limit');
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch todos');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    final cached = await loadCachedTodos();
    final favoritesById = {
      for (final item in cached) item.id: item.isFavorite,
    };
    final fetched = data
        .map((json) => TodoModel.fromJson(
              json as Map<String, dynamic>,
              isFavorite: favoritesById[json['id'] as int] ?? false,
            ))
        .toList();
    return fetched;
  }

  @override
  Future<List<TodoItem>> loadCachedTodos() async {
    final raw = _hiveService.todosBox.get(_cacheKey, defaultValue: []) as List;
    return raw
        .whereType<Map>()
        .map((map) => Map<String, dynamic>.from(map))
        .map(TodoModel.fromMap)
        .toList();
  }

  @override
  Future<void> saveTodos(List<TodoItem> todos) async {
    await _hiveService.todosBox.put(
      _cacheKey,
      todos.map((todo) {
        final model = TodoModel(
          id: todo.id,
          title: todo.title,
          completed: todo.completed,
          isFavorite: todo.isFavorite,
        );
        return model.toMap();
      }).toList(),
    );
    await _hiveService.cacheBox.put(_lastUpdatedKey, DateTime.now().toIso8601String());
  }
}
