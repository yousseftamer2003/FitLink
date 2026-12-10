import 'package:dio/dio.dart';
import 'package:fitlink_user/core/apis/api_error_model.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/core/constants/strings.dart';
import 'package:fitlink_user/core/networking/multipart_helper.dart';
import 'package:fitlink_user/core/networking/safe_api_call.dart';
import 'package:fitlink_user/features/auth/data/models/user_model.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';
import 'package:fitlink_user/features/profile/data/services/profile_services.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepoImpl implements ProfileRepository {
  ProfileRepoImpl({required ProfileServices profileServices})
      : _services = profileServices;

  final ProfileServices _services;

  @override
  Future<ApiResult<UserEntity>> getUserProfile() async {
    final result = await safeApiCall(_services.getUserProfile);
    return result.when(
      success: (response) => _userFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<UserEntity>> updateUserProfile(
    UpdateUserProfileInput input,
  ) async {
    if (input.profilePhotoPath != null) {
      final form = FormData.fromMap({
        '_method': MultipartHelper.methodOverridePut,
        ...MultipartHelper.withoutNulls({
          'full_name': input.fullName,
          'phone_number': input.phone,
          'email': input.email,
          'password': input.password,
          'password_confirmation': input.confirmPassword,
          'gender': input.gender,
          'date_of_birth': input.birthDate,
          'height_cm': input.height,
          'weight_kg': input.weight,
          'goal': input.goal,
          'experience_level': input.experienceLevel,
        }),
        'profile_photo': await MultipartHelper.fromPath(input.profilePhotoPath!),
      });
      final result = await safeApiCall(
        () => _services.updateUserProfileMultipart(form),
      );
      return result.when(
        success: (response) => _userFrom(response.data),
        failure: ApiResult.failure,
      );
    }

    final result = await safeApiCall(
      () => _services.updateUserProfile(
        MultipartHelper.withoutNulls({
          'full_name': input.fullName,
          'phone_number': input.phone,
          'email': input.email,
          'password': input.password,
          'password_confirmation': input.confirmPassword,
          'gender': input.gender,
          'date_of_birth': input.birthDate,
          'height_cm': input.height,
          'weight_kg': input.weight,
          'goal': input.goal,
          'experience_level': input.experienceLevel,
        }),
      ),
    );
    return result.when(
      success: (response) => _userFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> deleteUserAccount(String password) async {
    final result = await safeApiCall(
      () => _services.deleteUserAccount({'password': password}),
    );
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachWorkspaceProfile>> getCoachProfile() async {
    final result = await safeApiCall(_services.getCoachProfile);
    return result.when(
      success: (response) => _coachFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<CoachWorkspaceProfile>> updateCoachProfile(
    UpdateCoachProfileInput input,
  ) async {
    final hasFiles =
        input.profilePhotoPath != null || input.introVideoPath != null;
    if (hasFiles) {
      final map = <String, dynamic>{
        '_method': MultipartHelper.methodOverridePut,
        ..._coachBody(input),
      };
      if (input.profilePhotoPath != null) {
        map['profile_photo'] =
            await MultipartHelper.fromPath(input.profilePhotoPath!);
      }
      if (input.introVideoPath != null) {
        map['intro_video'] =
            await MultipartHelper.fromPath(input.introVideoPath!);
      }
      final result = await safeApiCall(
        () => _services.updateCoachProfileMultipart(FormData.fromMap(map)),
      );
      return result.when(
        success: (response) => _coachFrom(response.data),
        failure: ApiResult.failure,
      );
    }

    final result = await safeApiCall(
      () => _services.updateCoachProfile(_coachBody(input)),
    );
    return result.when(
      success: (response) => _coachFrom(response.data),
      failure: ApiResult.failure,
    );
  }

  @override
  Future<ApiResult<void>> deleteCoachAccount(String password) async {
    final result = await safeApiCall(
      () => _services.deleteCoachAccount({'password': password}),
    );
    return result.when(
      success: (_) => const ApiResult.success(null),
      failure: ApiResult.failure,
    );
  }

  Map<String, dynamic> _coachBody(UpdateCoachProfileInput input) {
    final body = MultipartHelper.withoutNulls({
      'full_name': input.fullName,
      'phone_number': input.phone,
      'email': input.email,
      'password': input.password,
      'password_confirmation': input.confirmPassword,
      'bio': input.bio,
      'years_of_experience': input.yearsOfExperience,
      'hourly_price': input.hourlyPrice,
      'monthly_price': input.monthlyPrice,
      'available_online': input.availableOnline,
      'available_in_person': input.availableInPerson,
      'availability_days': input.availabilityDays,
    });
    if (input.specializationIds != null) {
      body['specialization_ids'] = input.specializationIds;
    }
    if (input.skills != null) {
      body['skills'] = input.skills;
    }
    return body;
  }

  ApiResult<UserEntity> _userFrom(Map<String, dynamic> data) {
    final json = data['user'];
    if (json is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    return ApiResult.success(
      UserModel.fromJson(Map<String, dynamic>.from(json)),
    );
  }

  ApiResult<CoachWorkspaceProfile> _coachFrom(Map<String, dynamic> data) {
    final json = data['user'];
    if (json is! Map) {
      return ApiResult.failure(
        ApiErrorModel(message: ApiErrorConstants.defaultError),
      );
    }
    final map = Map<String, dynamic>.from(json);
    final user = UserModel.fromJson(map);
    PublicCoachProfileModel? profile;
    if (map['coach_profile'] is Map) {
      profile = PublicCoachProfileModel.fromJson(
        Map<String, dynamic>.from(map['coach_profile'] as Map),
      );
    }
    final specializations = (map['specializations'] as List<dynamic>? ?? [])
        .whereType<Map>()
        .map((e) => e['name']?.toString() ?? '')
        .where((e) => e.isNotEmpty)
        .toList();
    final skills = (map['skills'] as List<dynamic>? ?? [])
        .whereType<Map>()
        .map((e) => e['name']?.toString() ?? '')
        .where((e) => e.isNotEmpty)
        .toList();
    final certificates = (map['certificates'] as List<dynamic>? ?? [])
        .whereType<Map>()
        .map(
          (e) => CoachCertificate(
            title: e['title']?.toString() ?? '',
            issuer: e['issuer']?.toString() ?? '',
          ),
        )
        .toList();
    final transformations = (map['transformations'] as List<dynamic>? ?? [])
        .whereType<Map>()
        .map((e) => e['title']?.toString() ?? 'Transformation')
        .toList();

    return ApiResult.success(
      CoachWorkspaceProfile(
        id: user.id,
        name: user.name,
        phone: user.phone,
        email: user.email ?? '',
        bio: profile?.bio ?? '',
        yearsOfExperience: profile?.yearsOfExperience ?? 0,
        hourlyPrice: profile?.hourlyPrice ?? 0,
        monthlyPrice: profile?.monthlyPrice ?? 0,
        availableOnline: profile?.availableOnline ?? false,
        availableInPerson: profile?.availableInPerson ?? false,
        availabilityDays: profile?.availabilityDays ?? '',
        specializations: specializations,
        skills: skills,
        certificates: certificates,
        transformations: transformations,
        publicUrl: map['public_profile_url']?.toString() ?? '',
        pendingApproval: user.approvalStatus == 'pending',
      ),
    );
  }
}
