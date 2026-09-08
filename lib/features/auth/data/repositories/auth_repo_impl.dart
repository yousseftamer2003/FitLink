import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/auth/data/models/register_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/services/auth_services.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';

class AuthRepoImpl implements AuthRepository {
  AuthRepoImpl({required AuthServices authServices})
    : _authServices = authServices;
  final AuthServices _authServices;

  @override
  Future<ApiResult<UserEntity>> getUser() {
    // TODO: implement getUser
    throw UnimplementedError();
  }

  @override
  Future<ApiResult<UserEntity>> login({
    required String email,
    required String password,
  }) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<ApiResult<void>> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<ApiResult<UserEntity>> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
    required String gender,
    required String birthDate,
    required double height,
    required double weight,
    required String goal,
    required String experienceLevel,
  }) async {
    final result = await safeApiCall(
      () => _authServices.register(
        RegisterRequestBodyModel(
          name: name,
          email: email,
          password: password,
          confirmPassword: confirmPassword,
          phone: phone,
          gender: gender,
          birthDate: birthDate,
          height: height,
          weight: weight,
          goal: goal,
          experienceLevel: experienceLevel,
        ),
      ),
    );
    return await result.when(
      success: (data) async {
        await LocalStorageHelper.saveToken(data.token);
        return ApiResult.success(data.user);
      },
      failure: (error) async => ApiResult.failure(error),
    );
  }
}
