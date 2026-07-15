import 'package:dio/dio.dart';

class DynamicHeadersInterceptor extends Interceptor {
  final Map<String, String> Function() headersProvider;

  DynamicHeadersInterceptor({required this.headersProvider});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Update the request headers with the dynamic headers
    options.headers.addAll(headersProvider());
    super.onRequest(options, handler);
  }
}