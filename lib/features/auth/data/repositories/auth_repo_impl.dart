import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/core/notifications/push_notifications.dart';
import 'package:fitlink_user/features/auth/data/models/google_login_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/login_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/register_coach_form_mapper.dart';
import 'package:fitlink_user/features/auth/data/models/register_request_body_model.dart';
import 'package:fitlink_user/features/auth/data/models/specialization_model.dart';
import 'package:fitlink_user/features/auth/data/models/user_model.dart';
import 'package:fitlink_user/features/auth/data/services/auth_services.dart';
import 'package:fitlink_user/features/auth/data/services/google_auth_service.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/domain/repositories/auth_repository.dart';

class AuthRepoImpl implements AuthRepository {
  AuthRepoImpl({
    required AuthServices authServices,
    PushNotifications? pushNotifications,
    GoogleAuthService? googleAuthService,
  }) : _authServices = authServices,
       _pushNotifications = pushNotifications,
       _googleAuthService = googleAuthService ?? GoogleAuthService();
  final AuthServices _authServices;
  final PushNotifications? _pushNotifications;
  final GoogleAuthService _googleAuthService;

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
  }) async {
    final body = LoginRequestBodyModel(phone: phone, password: password);
    final result = await safeApiCall(() => _authServices.login(body));
    return await result.when(
      success: (data) async {
        await LocalStorageHelper.saveToken(data.token);
        await LocalStorageHelper.saveRole(data.user.role.name);
        await _pushNotifications?.ensurePermission();
        return ApiResult.success(data.user);
      },
      failure: (error) async => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<UserEntity>> signInWithGoogle() async {
    final String idToken;

    try {
      idToken = await _googleAuthService.idToken();
    } on GoogleSignInFailure catch (failure) {
      return ApiResult.failure(ApiErrorModel(message: failure.message));
    }

    final result = await safeApiCall(
      () => _authServices.googleLogin(
        GoogleLoginRequestBodyModel(idToken: idToken),
      ),
    );

    return await result.when(
      success: (data) async {
        await LocalStorageHelper.saveToken(data.token);
        await LocalStorageHelper.saveRole(data.user.role.name);
        await _pushNotifications?.ensurePermission();
        return ApiResult.success(data.user);
      },
      failure: (error) async => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<void>> logout() async {
    await _pushNotifications?.unregister();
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
        await _pushNotifications?.ensurePermission();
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
      final formData = await RegisterCoachFormMapper.toFormData(
        name: name,
        phone: phone,
        password: password,
        confirmPassword: confirmPassword,
        specializationIds: specializationIds,
        monthlySubscription: monthlySubscription ?? 0,
        certificateTitle: certificateTitle,
        certificateImagePath: certificateImagePath,
        email: email,
        gender: gender,
        birthDate: birthDate,
        bio: bio,
        yearsOfExperience: yearsOfExperience,
        hourlyPrice: hourlyPrice,
        availableOnline: availableOnline,
        availableInPerson: availableInPerson,
        certificateIssuer: certificateIssuer,
      );
      return _authServices.registerCoach(formData);
    });

    return result.when(
      success: (response) => _userFromMap(response.data),
      failure: ApiResult.failure,
    );
  }

  ApiResult<UserEntity> _userFromMap(Map<String, dynamic> data) {
    final userJson = data['user'];
    if (userJson is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    return ApiResult.success(
      UserModel.fromJson(Map<String, dynamic>.from(userJson)),
    );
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
