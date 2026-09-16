import 'package:dio/dio.dart';
import 'package:fitlink_user/core/networking/multipart_helper.dart';

class RegisterCoachFormMapper {
  RegisterCoachFormMapper._();

  static Future<FormData> toFormData({
    required String name,
    required String phone,
    required String password,
    required String confirmPassword,
    required List<int> specializationIds,
    required double monthlySubscription,
    required String certificateTitle,
    required String certificateImagePath,
    String? email,
    String? gender,
    String? birthDate,
    String? bio,
    int? yearsOfExperience,
    double? hourlyPrice,
    bool? availableOnline,
    bool? availableInPerson,
    String? certificateIssuer,
    String? availabilityDays,
    List<String>? skills,
    String? profilePhotoPath,
    String? introVideoPath,
  }) async {
    final formMap = <String, dynamic>{
      'full_name': name,
      'phone_number': phone,
      'password': password,
      'password_confirmation': confirmPassword,
      'monthly_price': monthlySubscription,
      'certificates[0][title]': certificateTitle,
      'certificates[0][image]': await MultipartHelper.fromPath(
        certificateImagePath,
      ),
    };

    if (email != null && email.isNotEmpty) formMap['email'] = email;
    if (gender != null && gender.isNotEmpty) formMap['gender'] = gender;
    if (birthDate != null && birthDate.isNotEmpty) {
      formMap['date_of_birth'] = birthDate;
    }
    if (bio != null && bio.isNotEmpty) formMap['bio'] = bio;
    if (yearsOfExperience != null) {
      formMap['years_of_experience'] = yearsOfExperience;
    }
    if (hourlyPrice != null) formMap['hourly_price'] = hourlyPrice;
    if (availableOnline != null) {
      formMap['available_online'] = availableOnline ? 1 : 0;
    }
    if (availableInPerson != null) {
      formMap['available_in_person'] = availableInPerson ? 1 : 0;
    }
    if (availabilityDays != null && availabilityDays.isNotEmpty) {
      formMap['availability_days'] = availabilityDays;
    }
    if (certificateIssuer != null && certificateIssuer.isNotEmpty) {
      formMap['certificates[0][issuer]'] = certificateIssuer;
    }
    if (profilePhotoPath != null && profilePhotoPath.isNotEmpty) {
      formMap['profile_photo'] = await MultipartHelper.fromPath(
        profilePhotoPath,
      );
    }
    if (introVideoPath != null && introVideoPath.isNotEmpty) {
      formMap['intro_video'] = await MultipartHelper.fromPath(introVideoPath);
    }

    for (var i = 0; i < specializationIds.length; i++) {
      formMap['specialization_ids[$i]'] = specializationIds[i];
    }
    if (skills != null) {
      for (var i = 0; i < skills.length; i++) {
        formMap['skills[$i]'] = skills[i];
      }
    }

    return FormData.fromMap(formMap);
  }
}
