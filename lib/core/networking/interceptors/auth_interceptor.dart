import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  static const String requiresAuthTokenKey = 'requiresAuthToken';
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.extra[requiresAuthTokenKey] != null && options.extra[requiresAuthTokenKey] == true) {
      options.headers['Authorization'] = 'Bearer ADD_YOUR_TOKEN_HERE'; // Replace with your actual token retrieval logic
      options.extra.remove(requiresAuthTokenKey);
    }
    super.onRequest(options, handler);
  }
}
