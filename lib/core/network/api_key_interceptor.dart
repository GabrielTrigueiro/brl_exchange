import 'package:dio/dio.dart';

// Interceptor that adds the API key to every request's query parameters.
class ApiKeyInterceptor extends Interceptor {
  final String apiKey;
  ApiKeyInterceptor(this.apiKey);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters['apiKey'] = apiKey;
    handler.next(options);
  }
}