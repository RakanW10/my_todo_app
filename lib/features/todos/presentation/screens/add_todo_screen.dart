import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_todo_app/core/presentation/widgets/loading_overlay.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo_form.dart';
import 'package:my_todo_app/features/todos/presentation/cubit/todo_cubit.dart';

class AddTodoScreen extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  AddTodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoCubit, TodoState>(
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(title: const Text('Add Todo')),
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  spacing: 16,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'Title'),
                    ),
                    TextField(
                      controller: descriptionController,
                      decoration: const InputDecoration(labelText: 'Description'),
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () {
                        final todo = TodoFrom(title: titleController.text, description: descriptionController.text);

                        context.read<TodoCubit>().addTodo(todo);
                      },
                      child: const Text('Add Todo'),
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            if (state is TodoLoadingState) LoadingOverlay(showLoader: true, dimBackground: true),
          ],
        );
      },
    );
  }
}
