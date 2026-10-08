import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/subscriptions/data/models/subscription_models.dart';
import 'package:retrofit/retrofit.dart';

part 'subscriptions_services.g.dart';

@RestApi()
abstract class SubscriptionsServices {
  factory SubscriptionsServices(Dio dio) = _SubscriptionsServices;

  @GET(ApiEndPoints.userSubscriptions)
  Future<BaseApiResponseMap> listUserSubscriptions();

  @POST(ApiEndPoints.userCoachSubscriptions)
  Future<BaseApiResponseMap> requestCoachSubscription(
    @Path('coach') String coachId,
    @Body() StoreSubscriptionRequestModel body,
  );

  @GET(ApiEndPoints.coachSubscriptions)
  Future<BaseApiResponseMap> listCoachSubscriptions();

  @POST(ApiEndPoints.coachSubscriptionAccept)
  Future<BaseApiResponseMap> acceptCoachSubscription(
    @Path('subscription') String subscriptionId,
    @Body() AcceptSubscriptionRequestModel body,
  );

  @POST(ApiEndPoints.coachSubscriptionReject)
  Future<BaseApiResponseMap> rejectCoachSubscription(
    @Path('subscription') String subscriptionId,
  );
}
