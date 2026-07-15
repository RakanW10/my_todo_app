import 'package:my_todo_app/features/todos/domain/entities/todo_form.dart';

class TodoFromModel extends TodoFrom {
  TodoFromModel({required super.title, required super.description});

  factory TodoFromModel.fromEntity(TodoFrom todoFrom) {
    return TodoFromModel(title: todoFrom.title, description: todoFrom.description);
  }

  Map<String, Object> toJson() {
    return {'title': title, 'description': description};
  }
}
