import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/local_token_storage.dart';
import 'package:fitlink_user/core/networking/session_interceptor.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

bool _isPublicAuthPath(String path) {
  return path.contains(ApiEndPoints.login) ||
      path.contains(ApiEndPoints.loginCoach) ||
      path.contains(ApiEndPoints.register) ||
      path.contains(ApiEndPoints.registerCoach);
}

Dio createDio({
  required String baseUrl,
  TokenProvider? tokenProvider,
  Duration connectTimeout = const Duration(seconds: 20),
  Duration receiveTimeout = const Duration(seconds: 20),
}) {
  final dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: connectTimeout,
    receiveTimeout: receiveTimeout,
    sendTimeout: const Duration(seconds: 60),
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  ));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        if (options.data is FormData) {
          options.headers.remove(Headers.contentTypeHeader);
        }
        if (tokenProvider != null && !_isPublicAuthPath(options.path)) {
          final token = await tokenProvider.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }
        return handler.next(options);
      },
    ),
  );

  dio.interceptors.add(SessionInterceptor());

  if (kDebugMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  return dio;
}
