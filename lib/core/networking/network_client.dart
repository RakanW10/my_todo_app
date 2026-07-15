import 'package:dio/dio.dart';
import 'package:my_todo_app/core/networking/network_request.dart';
import 'package:my_todo_app/core/networking/errors/network_exception.dart';
import 'package:my_todo_app/core/networking/interceptors/auth_interceptor.dart';
import 'package:my_todo_app/core/networking/network_request.dart';
import 'package:my_todo_app/core/networking/network_response.dart';

class NetworkClient {
  late Dio _dio;
  static NetworkClient shared = NetworkClient._privateConstructor();
  NetworkClient._privateConstructor() {
    _dio = Dio(BaseOptions(baseUrl: 'http://localhost:8080'));

    _dio.interceptors.add(AuthInterceptor());
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: true,
        error: true,
      ),
    );
  }

  Future<NetworkResponse<Body>> get<Body>({
    required NetworkRequest request,

    required Body Function(Response response) converter,
  }) async {
    try {
      final response = await _dio.get(
        request.endpoint,
        queryParameters: request.queryParams,

        cancelToken: request.cancelToken,
      );
      return NetworkResponse<Body>(
        body: converter(response),
        headers: response.headers.map,
        statusCode: response.statusCode,
      );
    } catch (error) {
      throw NetworkException.handle(error as Exception);
    }
  }

  Future<NetworkResponse<Body>> post<Body>({
    required NetworkRequest request,
    required Body Function(Response response) converter,
  }) async {
    try {
      final response = await _dio.post(
        request.endpoint,
        data: request.body,
        queryParameters: request.queryParams,
        options: _buildOptions(request),
        cancelToken: request.cancelToken,
      );
      return NetworkResponse<Body>(
        body: converter(response),
        headers: response.headers.map,
        statusCode: response.statusCode,
      );
    } catch (error) {
      throw NetworkException.handle(error as Exception);
    }
  }

  Future<NetworkResponse<Body>> put<Body>({
    required NetworkRequest request,
    required Body Function(Response response) converter,
  }) async {
    try {
      final response = await _dio.put(
        request.endpoint,
        data: request.body,
        queryParameters: request.queryParams,
        options: _buildOptions(request),
        cancelToken: request.cancelToken,
      );
      return NetworkResponse<Body>(
        body: converter(response),
        headers: response.headers.map,
        statusCode: response.statusCode,
      );
    } catch (error) {
      throw NetworkException.handle(error as Exception);
    }
  }

  Future<NetworkResponse<Body>> delete<Body>({
    required NetworkRequest request,
    required Body Function(Response response) converter,
  }) async {
    try {
      final response = await _dio.delete(
        request.endpoint,
        data: request.body,
        queryParameters: request.queryParams,
        options: _buildOptions(request),
        cancelToken: request.cancelToken,
      );
      return NetworkResponse<Body>(
        body: converter(response),
        headers: response.headers.map,
        statusCode: response.statusCode,
      );
    } catch (error) {
      throw NetworkException.handle(error as Exception);
    }
  }

  Future<NetworkResponse<Body>> patch<Body>({
    required NetworkRequest request,
    required Body Function(Response response) converter,
  }) async {
    try {
      final response = await _dio.patch(
        request.endpoint,
        data: request.body,
        queryParameters: request.queryParams,
        options: _buildOptions(request),
        cancelToken: request.cancelToken,
      );
      return NetworkResponse<Body>(
        body: converter(response),
        headers: response.headers.map,
        statusCode: response.statusCode,
      );
    } catch (error) {
      throw NetworkException.handle(error as Exception);
    }
  }

  Options _buildOptions(NetworkRequest request) {
    return Options(headers: request.headers, extra: {AuthInterceptor.requiresAuthTokenKey: request.requiresAuthToken});
  }
}
