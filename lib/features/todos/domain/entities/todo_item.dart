import 'package:equatable/equatable.dart';

class TodoItem extends Equatable {
  final int id;
  final String title;
  final bool completed;
  final bool isFavorite;

  const TodoItem({
    required this.id,
    required this.title,
    required this.completed,
    required this.isFavorite,
  });

  TodoItem copyWith({
    String? title,
    bool? completed,
    bool? isFavorite,
  }) {
    return TodoItem(
      id: id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [id, title, completed, isFavorite];
}
