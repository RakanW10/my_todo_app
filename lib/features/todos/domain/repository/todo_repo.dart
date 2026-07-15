import 'package:dartz/dartz.dart';
import 'package:my_todo_app/core/failures/failure.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo_form.dart';

abstract class TodoRepository {
  Future<Either<Failure, List<Todo>>> getTodos();
  Future<Either<Failure, Todo>> addTodo(TodoFrom todo);
  Future<void> updateTodo(Todo todo);
  Future<void> deleteTodo(Todo todo);
}
