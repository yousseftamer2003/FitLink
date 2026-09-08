import 'package:fitlink_user/core/apis/api_error_handler.dart';
import 'package:fitlink_user/core/apis/api_result.dart';

Future<ApiResult<T>> safeApiCall<T>(Future<T> Function() call) async {
  try {
    final data = await call();
    return ApiResult.success(data);
  } catch (e) {
    return ApiResult.failure(ApiErrorHandler.handle(e));
  }
}
