import 'package:fitlink_user/core/constants/app_config.dart';

class ApiEndPoints {
  static const String baseUrl = AppConfig.baseUrl;

  static const String register = '/auth/user/register';
  static const String login = '/auth/login';
  static const String googleLogin = '/auth/google';
  static const String registerCoach = '/auth/coach/register';
  static const String getUser = '/auth/me';
  static const String logout = '/auth/logout';
  static const String specializations = '/specializations';
  static const String coachSpecializations = '/coach/specializations';

  static const String userHome = '/user/home';
  static const String userCoaches = '/user/coaches';
  static const String userCoach = '/user/coaches/{coach}';
  static const String userCoachRatings = '/user/coaches/{coach}/ratings';
  static const String userCoachPlans = '/user/coaches/{coach}/plans';
  static const String userCoachPlan = '/user/coaches/{coach}/plans/{plan}';
  static const String userPlans = '/user/plans';
  static const String userPlan = '/user/plans/{plan}';
  static const String userPlanRequest = '/user/plans/{plan}/request';
  static const String userPlanRequests = '/user/plan-requests';
  static const String userSubscriptions = '/user/subscriptions';
  static const String userCoachSubscriptions =
      '/user/coaches/{coach}/subscriptions';
  static const String userProfile = '/user/profile';
  static const String userAccount = '/user/account';

  static const String coachProfile = '/coach/profile';
  static const String coachAccount = '/coach/account';
  static const String coachPlans = '/coach/plans';
  static const String coachPlan = '/coach/plans/{plan}';
  static const String coachPlanAssign = '/coach/plans/{plan}/assign';
  static const String coachPlanRequests = '/coach/plan-requests';
  static const String coachPlanRequestAccept =
      '/coach/plan-requests/{assignment}/accept';
  static const String coachPlanRequestReject =
      '/coach/plan-requests/{assignment}/reject';
  static const String coachSubscriptions = '/coach/subscriptions';
  static const String coachSubscriptionAccept =
      '/coach/subscriptions/{subscription}/accept';
  static const String coachSubscriptionReject =
      '/coach/subscriptions/{subscription}/reject';
  static const String coachPlanMeals = '/coach/plans/{plan}/meals';
  static const String coachPlanMeal = '/coach/plans/{plan}/meals/{meal}';
  static const String coachPlanExercises = '/coach/plans/{plan}/exercises';
  static const String coachPlanExercise =
      '/coach/plans/{plan}/exercises/{exercise}';

  static const String chatConversations = '/chat/conversations';
  static const String chatMessages = '/chat/conversations/{conversation}/messages';
  static const String chatSend = '/chat/messages/send';
  static const String chatRead = '/chat/conversations/{conversation}/read';
  static const String chatPin = '/chat/conversations/{conversation}/pin';
  static const String broadcastingAuth = '/broadcasting/auth';

  static const String deviceTokens = '/device-tokens';
  static const String notifications = '/notifications';
  static const String notificationRead = '/notifications/{notification}/read';
  static const String notificationsReadAll = '/notifications/read-all';
}

class StorageKeys {
  static const String onboardingCompleted = 'onboarding_completed';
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
  static const String tooManyRequests =
      'Too many requests. Please wait a moment and try again.';
}
