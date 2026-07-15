import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_todo_app/features/todos/presentation/cubit/todo_cubit.dart';
import 'package:my_todo_app/features/todos/presentation/widgets/todo_card.dart';

class TodosScreen extends StatelessWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              GoRouter.of(context).go('/add-todo');
            },
          ),
        ],
      ),
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          switch (state) {
            case TodoLoadingState():
              return _buildLoading();
            case TodoLoadedState():
              if (state.todos.isEmpty) {
                return _buildEmpty();
              } else {
                return _buildLoaded(state);
              }
            case TodoErrorState():
              return _buildError();
          }
        },
      ),
    );
  }

  Center _buildError() => const Center(child: Text("Error occurred"));

  Center _buildLoading() => const Center(child: CircularProgressIndicator());

  Center _buildEmpty() => const Center(child: Text("No todos"));

  ListView _buildLoaded(TodoLoadedState state) {
    return ListView.builder(
      itemCount: state.todos.length,
      itemBuilder: (context, index) {
        final todo = state.todos[index];
        return TodoCard(
          todo: todo,
          onTap: () {
            context.read<TodoCubit>().toggleTodo(todo);
          },
        );
      },
    );
  }
}
