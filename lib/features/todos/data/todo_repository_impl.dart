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
    const maxRetries = 3;
    int retryCount = 0;
    
    while (retryCount < maxRetries) {
      try {
        // Calculate start for pagination
        final start = page * limit;
        
        // Use HTTPS for better compatibility in release mode
        final uri = Uri.parse('https://jsonplaceholder.typicode.com/todos?_start=$start&_limit=$limit');
        
        final response = await http.get(
          uri,
          headers: {
            'Accept': 'application/json',
            'User-Agent': 'Flutter-Todo-App/1.0',
            'Connection': 'keep-alive',
          },
        ).timeout(
          const Duration(seconds: 20),
          onTimeout: () => throw Exception('Request timeout after 20 seconds'),
        );

        if (response.statusCode != 200) {
          throw Exception('API returned status ${response.statusCode}: ${response.body}');
        }

        final data = jsonDecode(response.body) as List<dynamic>;
        
        if (data.isEmpty) {
          return [];
        }

        // Get cached todos to preserve favorite status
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
      } catch (e) {
        retryCount++;
        
        if (retryCount >= maxRetries) {
          // Return cached data if available, otherwise rethrow
          final cached = await loadCachedTodos();
          if (cached.isNotEmpty) {
            return cached;
          }
          throw Exception('Failed to fetch todos after $maxRetries attempts: $e');
        }
        
        // Wait before retrying (exponential backoff)
        await Future.delayed(Duration(milliseconds: 1000 * retryCount));
      }
    }
    
    throw Exception('Unexpected error in fetchTodos');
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
