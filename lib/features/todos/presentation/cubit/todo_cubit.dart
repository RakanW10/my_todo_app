import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo_form.dart';
import 'package:my_todo_app/features/todos/domain/usecases/add_todo_usecase.dart';
import 'package:my_todo_app/features/todos/domain/usecases/get_todos_usecase.dart';

part 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final GetTodosUsecase getTodosUsecase;
  final AddTodoUsecase addTodoUsecase;
  TodoCubit({required this.getTodosUsecase, required this.addTodoUsecase}) : super(TodoLoadingState());

  void loadTodos() async {
    final result = await getTodosUsecase.call();
    result.fold(
      (error) {
        emit(TodoErrorState());
      },
      (todos) {
        emit(TodoLoadedState(todos));
      },
    );
  }

  void toggleTodo(Todo todo) {
    if (state is TodoLoadedState) {
      final loadedState = state as TodoLoadedState;
      loadedState.todos.forEach((t) {
        if (t.id == todo.id) {
          t.isDone = !t.isDone;
        }
        emit(TodoLoadedState(List.from(loadedState.todos)));
      });
    } else {
      print("Cannot toggle todo, current state is not TodoLoadedState");
    }
  }

  void addTodo(TodoFrom todo) async {
    if (state is TodoLoadedState) {
      final loadedState = state as TodoLoadedState;
      emit(TodoLoadingState());
      final result = await addTodoUsecase.call(todo);
      result.fold(
        (error) {
          emit(TodoErrorState());
        },
        (newTodo) {
          final updatedTodos = List<Todo>.from(loadedState.todos)..add(newTodo);
          emit(TodoLoadedState(updatedTodos));
        },
      );
    } else {
      print("Cannot add todo, current state is not TodoLoadedState");
    }
  }
}
