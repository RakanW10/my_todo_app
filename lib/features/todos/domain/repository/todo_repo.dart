import 'package:my_todo_app/features/todos/domain/entities/todo.dart';

abstract class TodoRepository {
  List<Todo> getTodos();
  void addTodo(Todo todo);
  void updateTodo(Todo todo);
  void deleteTodo(Todo todo);
}
