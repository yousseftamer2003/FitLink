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
          return _handleError(error.response?.statusCode, error.response?.data);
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

ApiErrorModel _handleError(int? statusCode, dynamic data) {
  if (statusCode == 429) {
    return ApiErrorModel(message: ApiErrorConstants.tooManyRequests);
  }
  final fallback = statusCode == 401
      ? ApiErrorConstants.unauthorized
      : ApiErrorConstants.defaultError;
  if (data is! Map) {
    return ApiErrorModel(message: fallback);
  }
  final map = Map<String, dynamic>.from(data);
  var message = map['message']?.toString();
  if (message == null || message.isEmpty) {
    message = fallback;
  }
  final errors = map['errors'];
  Map<String, dynamic>? dataMap;
  if (errors is Map) {
    dataMap = Map<String, dynamic>.from(errors);
    if (errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is List && first.isNotEmpty) {
        message = first.first.toString();
      } else if (first != null) {
        message = first.toString();
      }
    }
  } else if (map['data'] is Map) {
    dataMap = Map<String, dynamic>.from(map['data'] as Map);
  }
  return ApiErrorModel(message: message, data: dataMap);
}
