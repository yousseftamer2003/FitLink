import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/strings.dart';

import 'api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(message: ApiErrorConstants.timeoutError);
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(message: ApiErrorConstants.timeoutError);
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(message: ApiErrorConstants.timeoutError);
        case DioExceptionType.badCertificate:
          return ApiErrorModel(message: ApiErrorConstants.defaultError);
        case DioExceptionType.badResponse:
          return _handleError(error.response?.data);
        case DioExceptionType.cancel:
          return ApiErrorModel(message: ApiErrorConstants.cancelError);
        case DioExceptionType.connectionError:
          return ApiErrorModel(message: ApiErrorConstants.noInternetError);
        case DioExceptionType.unknown:
          return ApiErrorModel(message: ApiErrorConstants.defaultError);
        case DioExceptionType.transformTimeout:
          return ApiErrorModel(message: ApiErrorConstants.timeoutError);
      }
    } else {
      log(error.toString());
      return ApiErrorModel(message: ApiErrorConstants.defaultError);
    }
  }
}

ApiErrorModel _handleError(dynamic data) {
  if (data['data'] is List) {
    return ApiErrorModel(
      message: data['message'] ?? ApiErrorConstants.defaultError,
    );
  }
  return ApiErrorModel(
    message: data['message'] ?? ApiErrorConstants.defaultError,
    data: data['data'],
  );
}
