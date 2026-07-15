import 'package:flutter/material.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;
  void Function()? onTap;
  TodoCard({super.key, required this.todo, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(todo.title, style: TextStyle(color: Theme.of(context).colorScheme.primary)),
        subtitle: Text(todo.description, style: TextStyle(color: Theme.of(context).colorScheme.secondary)),
        trailing: Icon(
          todo.isDone ? Icons.check_circle : Icons.check_box_outline_blank,
          color: Theme.of(context).colorScheme.secondary,
        ),
        onTap: onTap,
      ),
    );
  }
}
