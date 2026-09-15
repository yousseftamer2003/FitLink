import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/auth/data/models/login_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/register_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/specialization_model.dart';
import 'package:fitlink_user/features/auth/data/models/user_model.dart';
import 'package:fitlink_user/features/auth/data/services/auth_services.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';

class AuthRepoImpl implements AuthRepository {
  AuthRepoImpl({required AuthServices authServices})
    : _authServices = authServices;
  final AuthServices _authServices;

  @override
  Future<ApiResult<UserEntity>> getUser() async {
    final result = await safeApiCall(_authServices.getMe);
    return result.when(
      success: (response) => _userFromMap(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<UserEntity>> login({
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    final body = LoginRequestBodyModel(phone: phone, password: password);
    final result = await safeApiCall(
      () => role == UserRole.coach
          ? _authServices.loginCoach(body)
          : _authServices.login(body),
    );
    return await result.when(
      success: (data) async {
        await LocalStorageHelper.saveToken(data.token);
        await LocalStorageHelper.saveRole(data.user.role.name);
        return ApiResult.success(data.user);
      },
      failure: (error) async => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<void>> logout() async {
    final result = await safeApiCall(_authServices.logout);
    await LocalStorageHelper.clearToken();
    await LocalStorageHelper.clearRole();
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: (_) => const ApiResult.success(null),
    );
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
        await LocalStorageHelper.saveRole(data.user.role.name);
        return ApiResult.success(data.user);
      },
      failure: (error) async => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<UserEntity>> registerCoach({
    required String name,
    required String phone,
    required String password,
    required String confirmPassword,
    String? email,
    String? gender,
    String? birthDate,
    String? bio,
    int? yearsOfExperience,
    double? hourlyPrice,
    double? monthlySubscription,
    required List<int> specializationIds,
    bool? availableOnline,
    bool? availableInPerson,
    required String certificateTitle,
    String? certificateIssuer,
    required String certificateImagePath,
  }) async {
    final result = await safeApiCall(() async {
      final formMap = <String, dynamic>{
        'full_name': name,
        'monthly_price': monthlySubscription,
        'phone_number': phone,
        'password': password,
        'password_confirmation': confirmPassword,
        if (email != null && email.isNotEmpty) 'email': email,
        'gender': ?gender,
        'date_of_birth': birthDate,
        if (bio != null && bio.isNotEmpty) 'bio': bio,
        'years_of_experience': ?yearsOfExperience,
        'hourly_price': ?hourlyPrice,
        if (availableOnline != null)
          'available_online': availableOnline ? 1 : 0,
        if (availableInPerson != null)
          'available_in_person': availableInPerson ? 1 : 0,
        'certificates[0][title]': certificateTitle,
        if (certificateIssuer != null && certificateIssuer.isNotEmpty)
          'certificates[0][issuer]': certificateIssuer,
        'certificates[0][image]': await MultipartFile.fromFile(
          certificateImagePath,
          filename: certificateImagePath.split(RegExp(r'[/\\]')).last,
        ),
      };
      for (var i = 0; i < specializationIds.length; i++) {
        formMap['specialization_ids[$i]'] = specializationIds[i];
      }
      final formData = FormData.fromMap(formMap);
      return _authServices.registerCoach(formData);
    });

    return result.when(
      success: (response) => _userFromMap(response.data),
      failure: ApiResult.failure,
    );
  }

  ApiResult<UserEntity> _userFromMap(Map<String, dynamic> data) {
    final userJson = data['user'];
    if (userJson is! Map<String, dynamic>) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    return ApiResult.success(UserModel.fromJson(userJson));
  }

  @override
  Future<ApiResult<List<SpecializationEntity>>> getSpecializations() async {
    final result = await safeApiCall(_authServices.getSpecializations);
    return result.when(
      success: (response) {
        final raw = response.data['specializations'];
        if (raw is! List) {
          return ApiResult.failure(
            ApiErrorModel(message: ApiErrorConstants.defaultError),
          );
        }
        final specializations = raw
            .whereType<Map>()
            .map(
              (item) => SpecializationModel.fromJson(
                Map<String, dynamic>.from(item),
              ),
            )
            .toList();
        return ApiResult.success(specializations);
      },
      failure: ApiResult.failure,
    );
  }
}
