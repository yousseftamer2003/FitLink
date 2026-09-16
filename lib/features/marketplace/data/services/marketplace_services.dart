import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';
import 'package:retrofit/retrofit.dart';

part 'marketplace_services.g.dart';

@RestApi()
abstract class MarketplaceServices {
  factory MarketplaceServices(Dio dio) = _MarketplaceServices;

  @GET(ApiEndPoints.userHome)
  Future<BaseApiResponseMap> getHome();

  @GET(ApiEndPoints.userCoaches)
  Future<BaseApiResponseMap> listCoaches({
    @Query('search') String? search,
    @Query('page') int? page,
  });

  @GET(ApiEndPoints.userCoach)
  Future<BaseApiResponseMap> getCoach(@Path('coach') String coachId);

  @POST(ApiEndPoints.userCoachRatings)
  Future<BaseApiResponseMap> rateCoach(
    @Path('coach') String coachId,
    @Body() StoreCoachRatingRequestModel body,
  );

  @GET(ApiEndPoints.userCoachPlans)
  Future<BaseApiResponseMap> listCoachPlans(@Path('coach') String coachId);

  @GET(ApiEndPoints.userCoachPlan)
  Future<BaseApiResponseMap> getCoachPlan(
    @Path('coach') String coachId,
    @Path('plan') String planId,
  );
}
