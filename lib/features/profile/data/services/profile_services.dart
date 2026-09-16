import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_services.g.dart';

@RestApi()
abstract class ProfileServices {
  factory ProfileServices(Dio dio) = _ProfileServices;

  @GET(ApiEndPoints.userProfile)
  Future<BaseApiResponseMap> getUserProfile();

  @PUT(ApiEndPoints.userProfile)
  Future<BaseApiResponseMap> updateUserProfile(@Body() Map<String, dynamic> body);

  @POST(ApiEndPoints.userProfile)
  @MultiPart()
  Future<BaseApiResponseMap> updateUserProfileMultipart(@Body() FormData body);

  @DELETE(ApiEndPoints.userAccount)
  Future<BaseApiResponseMap> deleteUserAccount(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiEndPoints.coachProfile)
  Future<BaseApiResponseMap> getCoachProfile();

  @PUT(ApiEndPoints.coachProfile)
  Future<BaseApiResponseMap> updateCoachProfile(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiEndPoints.coachProfile)
  @MultiPart()
  Future<BaseApiResponseMap> updateCoachProfileMultipart(@Body() FormData body);

  @DELETE(ApiEndPoints.coachAccount)
  Future<BaseApiResponseMap> deleteCoachAccount(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiEndPoints.coachSpecializations)
  Future<BaseApiResponseMap> getCoachSpecializations();
}
