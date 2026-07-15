import 'package:my_todo_app/core/networking/api_endpoints.dart';
import 'package:my_todo_app/core/networking/network_client.dart';
import 'package:my_todo_app/core/networking/network_request.dart';
import 'package:my_todo_app/features/todos/data/models/todo_from_model.dart';
import 'package:my_todo_app/features/todos/data/models/todo_mdoel.dart';
import 'package:my_todo_app/features/todos/domain/entities/todo.dart';

class TodoRemoteDataSource {
  Future<List<TodoModel>> getTodos() async {
    final request = NetworkRequest(
      endpoint: ApiEndpoint.todos,
      headers: {'Content-Type': 'application/json', "Accept-Type": "application/json"},
    );

    final responseData = await NetworkClient.shared.get(
      request: request,
      converter: (response) {
        if (response.statusCode == 200) {
          final List<dynamic> data = response.data;
          return data.map((json) => TodoModel.fromJson(json)).toList();
        } else {
          throw Exception('Failed to load todos');
        }
      },
    );

    if (responseData.body != null) {
      return responseData.body as List<TodoModel>;
    } else {
      throw Exception('Failed to load todos');
    }
  }

  Future<Todo> createTodo(TodoFromModel todoFrom) async {
    await Future.delayed(const Duration(seconds: 3)); // Simulate network delay
    final request = NetworkRequest(
      endpoint: ApiEndpoint.todos,
      headers: {'Content-Type': 'application/json', "Accept-Type": "application/json"},
      body: todoFrom.toJson(),
    );

    final responseData = await NetworkClient.shared.post(
      request: request,
      converter: (response) {
        if (response.statusCode == 201) {
          return TodoModel.fromJson(response.data);
        } else {
          throw Exception('Failed to create todo');
        }
      },
    );

    if (responseData.body != null) {
      return responseData.body as Todo;
    } else {
      throw Exception('Failed to create todo');
    }
  }
}
