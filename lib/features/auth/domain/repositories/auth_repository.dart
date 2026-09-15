import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<ApiResult<UserEntity>> login({
    required String phone,
    required String password,
    required UserRole role,
  });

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
  });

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
  });

  Future<ApiResult<UserEntity>> getUser();

  Future<ApiResult<List<SpecializationEntity>>> getSpecializations();

  Future<ApiResult<void>> logout();
}
