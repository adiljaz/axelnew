import 'package:forinterview/features/todos/domain/entities/todo_item.dart';

abstract class TodoRepository {
  Future<List<TodoItem>> fetchTodos({required int page, required int limit});
  Future<List<TodoItem>> loadCachedTodos();
  Future<void> saveTodos(List<TodoItem> todos);
}
