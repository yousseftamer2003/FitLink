import 'package:dio/dio.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/features/auth/data/models/register_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/register_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_services.g.dart';

@RestApi()
abstract class AuthServices {
  factory AuthServices(Dio dio) = _AuthServices;

  @POST(ApiEndPoints.register)
  Future<RegisterResponseModel> register(@Body() RegisterRequestBodyModel request);
}