import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_todo_app/features/todos/data/datasources/todo_remote_data_source.dart';
import 'package:my_todo_app/features/todos/data/repositories/todo_repo_impl.dart';
import 'package:my_todo_app/features/todos/domain/repository/todo_repo.dart';
import 'package:my_todo_app/features/todos/domain/usecases/add_todo_usecase.dart';
import 'package:my_todo_app/features/todos/domain/usecases/get_todos_usecase.dart';
import 'package:my_todo_app/features/todos/presentation/cubit/todo_cubit.dart';
import 'package:my_todo_app/features/todos/presentation/screens/add_todo_screen.dart';
import 'package:my_todo_app/features/todos/presentation/screens/todos_screen.dart';

abstract class AppRouter {
  static GoRouter routerConfig() {
    final TodoCubit todoCubit = TodoCubit(
      getTodosUsecase: GetTodosUsecase(
        TodoRepoImpl(todoRemoteDataSource: TodoRemoteDataSource()),
      ), //TODO: refactor this line to use get
      addTodoUsecase: AddTodoUsecase(TodoRepoImpl(todoRemoteDataSource: TodoRemoteDataSource())),
    )..loadTodos();

    return GoRouter(
      debugLogDiagnostics: true,
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => BlocProvider(create: (context) => todoCubit, child: TodosScreen()),
          routes: [
            GoRoute(
              path: 'add-todo',
              builder: (context, state) => BlocProvider.value(value: todoCubit, child: AddTodoScreen()),
            ),
          ],
        ),
      ],
    );
  }
}
