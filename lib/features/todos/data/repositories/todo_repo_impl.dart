import 'package:dartz/dartz.dart';
import 'package:my_todo_app/core/failures/failure.dart';
import 'package:my_todo_app/features/todos/data/datasources/todo_remote_data_source.dart';
import 'package:my_todo_app/features/todos/data/models/todo_from_model.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo_form.dart';
import 'package:my_todo_app/features/todos/domain/repository/todo_repo.dart';

class TodoRepoImpl implements TodoRepository {
  final TodoRemoteDataSource todoRemoteDataSource;

  TodoRepoImpl({required this.todoRemoteDataSource});

  @override
  Future<Either<Failure, Todo>> addTodo(TodoFrom todo) async {
    try {
      final newTodo = await todoRemoteDataSource.createTodo(TodoFromModel.fromEntity(todo));
      return Right(newTodo);
    } catch (e) {
      return Left(ServerFailure('Failed to add todo'));
    }
  }

  @override
  Future<void> deleteTodo(Todo todo) async {
    // TODO: implement deleteTodo
  }

  @override
  Future<Either<Failure, List<Todo>>> getTodos() async {
    try {
      final todos = await todoRemoteDataSource.getTodos();
      return Right(todos);
    } catch (e) {
      return Left(ServerFailure('Failed to load todos'));
    }
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    // TODO: implement updateTodo
  }
}
