import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/repository/todo_repo.dart';

class AddTodoUsecase {
  final TodoRepository todoRepository;

  AddTodoUsecase(this.todoRepository);

  void call(Todo todo) {
    todoRepository.addTodo(todo);
  }
}
