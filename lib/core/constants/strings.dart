class ApiEndPoints {
  static const String baseUrl = 'https://fitlink.soft-ora.com/api';
  static const String register = '/auth/user/register';
  static const String login = '/auth/user/login';
  static const String registerCoach = '/auth/coach/register';
  static const String loginCoach = '/auth/coach/login';
  static const String getUser = '/auth/me';
  static const String logout = '/auth/logout';
  static const String specializations = '/specializations';
}

class ApiErrorConstants {
  static const String noContent = 'No Content';
  static const String badRequest = 'Bad Request';
  static const String unauthorized = 'Unauthorized';
  static const String forbidden = 'Forbidden';
  static const String notFound = 'Not Found';
  static const String internalServerError = 'Internal Server Error';
  static const String timeoutError = 'Timeout Error';
  static const String cacheError = 'Cache Error';
  static const String noInternetError = 'No Internet Error';
  static const String defaultError = 'Something went wrong';
  static const String cancelError = 'Cancel Error';
}
