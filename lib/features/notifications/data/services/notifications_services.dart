import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:retrofit/retrofit.dart';

part 'notifications_services.g.dart';

@RestApi()
abstract class NotificationsServices {
  factory NotificationsServices(Dio dio) = _NotificationsServices;

  @GET(ApiEndPoints.notifications)
  Future<BaseApiResponseMap> listNotifications(@Query('page') int page);

  @POST(ApiEndPoints.notificationRead)
  Future<BaseApiResponseMap> markAsRead(
    @Path('notification') String notificationId,
  );

  @POST(ApiEndPoints.notificationsReadAll)
  Future<BaseApiResponseMap> markAllAsRead();
}
