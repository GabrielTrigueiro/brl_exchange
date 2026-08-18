import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'api_key_interceptor.dart';

// Dio client for making HTTP requests.
Dio createDioClient() {
  
  final dio = Dio(BaseOptions(
    baseUrl: 'https://api-brl-exchange.actionlabs.com.br/api/1.0/open',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  dio.interceptors.add(
    ApiKeyInterceptor(const String.fromEnvironment('API_KEY')),
  );

  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(responseBody: true));
  }

  return dio;
}