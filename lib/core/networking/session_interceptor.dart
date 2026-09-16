import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/router/app_navigator.dart';
import 'package:fitlink_user/core/router/routes.dart';

class SessionInterceptor extends Interceptor {
  bool _handlingUnauthorized = false;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final status = err.response?.statusCode;
    final path = err.requestOptions.path;
    final isAuthLogout = path.contains(ApiEndPoints.logout);
    final isPublicAuth =
        path.contains(ApiEndPoints.login) ||
        path.contains(ApiEndPoints.loginCoach) ||
        path.contains(ApiEndPoints.register) ||
        path.contains(ApiEndPoints.registerCoach);
    if (status == 401 && !isAuthLogout && !isPublicAuth) {
      _handleUnauthorized();
    }
    handler.next(err);
  }

  Future<void> _handleUnauthorized() async {
    if (_handlingUnauthorized) return;
    _handlingUnauthorized = true;
    await LocalStorageHelper.clearToken();
    await LocalStorageHelper.clearRole();
    final navigator = AppNavigator.state;
    if (navigator != null) {
      navigator.pushNamedAndRemoveUntil(Routes.login, (route) => false);
    }
    _handlingUnauthorized = false;
  }
}
