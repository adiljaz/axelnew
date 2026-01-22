import 'package:forinterview/features/todos/domain/entities/todo_item.dart';

class TodoModel extends TodoItem {
  const TodoModel({
    required super.id,
    required super.title,
    required super.completed,
    required super.isFavorite,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json, {bool isFavorite = false}) {
    return TodoModel(
      id: json['id'] as int,
      title: json['title'] as String,
      completed: json['completed'] as bool? ?? false,
      isFavorite: isFavorite,
    );
  }

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as int,
      title: map['title'] as String,
      completed: map['completed'] as bool,
      isFavorite: map['is_favorite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'completed': completed,
      'is_favorite': isFavorite,
    };
  }
}
