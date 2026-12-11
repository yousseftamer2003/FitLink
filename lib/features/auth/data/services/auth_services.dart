import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/base_api_response.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/auth/data/models/google_login_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/login_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/register_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/register_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_services.g.dart';

@RestApi()
abstract class AuthServices {
  factory AuthServices(Dio dio) = _AuthServices;

  @POST(ApiEndPoints.register)
  Future<RegisterResponseModel> register(
    @Body() RegisterRequestBodyModel request,
  );

  @POST(ApiEndPoints.login)
  Future<RegisterResponseModel> login(@Body() LoginRequestBodyModel request);

  @POST(ApiEndPoints.googleLogin)
  Future<RegisterResponseModel> googleLogin(
    @Body() GoogleLoginRequestBodyModel request,
  );

  @POST(ApiEndPoints.registerCoach)
  @MultiPart()
  Future<BaseApiResponseMap> registerCoach(@Body() FormData formData);

  @GET(ApiEndPoints.getUser)
  Future<BaseApiResponseMap> getMe();

  @GET(ApiEndPoints.specializations)
  Future<BaseApiResponseMap> getSpecializations();

  @POST(ApiEndPoints.logout)
  Future<BaseApiResponseMap> logout();
}
