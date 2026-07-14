import 'package:flutter/material.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';
import 'package:my_todo_app/features/todos/presentation/widgets/todo_card.dart';

class TodosScreen extends StatelessWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todos App')),
      body: ListView.builder(
        itemCount: Todo.dummyTodos.length,
        itemBuilder: (context, index) {
          final todo = Todo.dummyTodos[index];
          return TodoCard(todo: todo);
        },
      ),
    );
  }
}
