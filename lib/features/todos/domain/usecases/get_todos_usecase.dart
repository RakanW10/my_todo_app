import 'package:dartz/dartz.dart';
import 'package:my_todo_app/core/failures/failure.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/repository/todo_repo.dart';

class GetTodosUsecase {
  final TodoRepository todoRepository;

  GetTodosUsecase(this.todoRepository);

  Future<Either<Failure, List<Todo>>> call() {
    return todoRepository.getTodos();
  }
}
