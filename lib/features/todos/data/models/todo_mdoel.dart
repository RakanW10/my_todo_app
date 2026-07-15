import 'package:my_todo_app/features/todos/domain/entities/todo.dart';

class TodoModel extends Todo {
  TodoModel({required super.id, required super.title, required super.description, required super.isDone});

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      title: json['title'] as String,
      description: json['description'] as String,
      isDone: json['isDone'] as bool,
    );
  }
}
