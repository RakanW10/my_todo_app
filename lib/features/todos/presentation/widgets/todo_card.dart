import 'package:flutter/material.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;
  const TodoCard({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(todo.title),
        subtitle: Text(todo.description),
        trailing: Icon(Icons.check_circle_outline),
        onTap: () => print('Tapped on todo ${todo.title}'),
      ),
    );
  }
}
