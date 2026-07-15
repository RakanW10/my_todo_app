import 'package:dartz/dartz.dart';
import 'package:my_todo_app/core/failures/failure.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo_form.dart';
import 'package:my_todo_app/features/todos/domain/repository/todo_repo.dart';

class AddTodoUsecase {
  final TodoRepository todoRepository;

  AddTodoUsecase(this.todoRepository);

  Future<Either<Failure, Todo>> call(TodoFrom todo) async {
    return await todoRepository.addTodo(todo);
  }
}
