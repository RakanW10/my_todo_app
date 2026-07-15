part of 'todo_cubit.dart';

@immutable
sealed class TodoState {}

final class TodoLoadingState extends TodoState {}

final class TodoLoadedState extends TodoState {
  final List<Todo> todos;
  TodoLoadedState(this.todos);
}

final class TodoErrorState extends TodoState {}

