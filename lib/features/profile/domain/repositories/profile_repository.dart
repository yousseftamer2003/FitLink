import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';

class UpdateUserProfileInput {
  const UpdateUserProfileInput({
    this.fullName,
    this.phone,
    this.email,
    this.password,
    this.confirmPassword,
    this.gender,
    this.birthDate,
    this.height,
    this.weight,
    this.goal,
    this.experienceLevel,
    this.profilePhotoPath,
  });

  final String? fullName;
  final String? phone;
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? gender;
  final String? birthDate;
  final double? height;
  final double? weight;
  final String? goal;
  final String? experienceLevel;
  final String? profilePhotoPath;
}

class UpdateCoachProfileInput {
  const UpdateCoachProfileInput({
    this.fullName,
    this.phone,
    this.email,
    this.password,
    this.confirmPassword,
    this.bio,
    this.yearsOfExperience,
    this.hourlyPrice,
    this.monthlyPrice,
    this.availableOnline,
    this.availableInPerson,
    this.availabilityDays,
    this.specializationIds,
    this.skills,
    this.profilePhotoPath,
    this.introVideoPath,
  });

  final String? fullName;
  final String? phone;
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? bio;
  final int? yearsOfExperience;
  final double? hourlyPrice;
  final double? monthlyPrice;
  final bool? availableOnline;
  final bool? availableInPerson;
  final String? availabilityDays;
  final List<int>? specializationIds;
  final List<String>? skills;
  final String? profilePhotoPath;
  final String? introVideoPath;
}

abstract class ProfileRepository {
  Future<ApiResult<UserEntity>> getUserProfile();

  Future<ApiResult<UserEntity>> updateUserProfile(UpdateUserProfileInput input);

  Future<ApiResult<void>> deleteUserAccount(String password);

  Future<ApiResult<CoachWorkspaceProfile>> getCoachProfile();

  Future<ApiResult<CoachWorkspaceProfile>> updateCoachProfile(
    UpdateCoachProfileInput input,
  );

  Future<ApiResult<void>> deleteCoachAccount(String password);
}
