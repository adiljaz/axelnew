part of 'todo_bloc.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  const factory TodoEvent.loadRequested() = TodoLoadRequested;
  const factory TodoEvent.refreshRequested() = TodoRefreshRequested;
  const factory TodoEvent.loadMoreRequested() = TodoLoadMoreRequested;
  const factory TodoEvent.searchChanged(String query) = TodoSearchChanged;
  const factory TodoEvent.favoriteToggled(int todoId) = TodoFavoriteToggled;

  @override
  List<Object?> get props => [];
}

class TodoLoadRequested extends TodoEvent {
  const TodoLoadRequested();
}

class TodoRefreshRequested extends TodoEvent {
  const TodoRefreshRequested();
}

class TodoLoadMoreRequested extends TodoEvent {
  const TodoLoadMoreRequested();
}

class TodoSearchChanged extends TodoEvent {
  final String query;

  const TodoSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class TodoFavoriteToggled extends TodoEvent {
  final int todoId;

  const TodoFavoriteToggled(this.todoId);

  @override
  List<Object?> get props => [todoId];
}
