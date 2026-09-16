// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  name: json['full_name'] as String,
  email: json['email'] as String?,
  phone: json['phone_number'] as String,
  role: $enumDecode(
    _$UserRoleEnumMap,
    json['role'],
    unknownValue: UserRole.user,
  ),
  gender: json['gender'] as String?,
  birthDate: json['date_of_birth'] as String?,
  height: (json['height_cm'] as num?)?.toDouble(),
  weight: (json['weight_kg'] as num?)?.toDouble(),
  goal: json['goal'] as String?,
  experienceLevel: json['experience_level'] as String?,
  countryId: (json['country_id'] as num?)?.toInt(),
  cityId: (json['city_id'] as num?)?.toInt(),
  profilePicture: json['profile_photo_url'] as String?,
  status: json['status'] as String?,
  approvalStatus: json['approval_status'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.name,
  'email': instance.email,
  'phone_number': instance.phone,
  'role': _$UserRoleEnumMap[instance.role]!,
  'gender': instance.gender,
  'date_of_birth': instance.birthDate,
  'height_cm': instance.height,
  'weight_kg': instance.weight,
  'goal': instance.goal,
  'experience_level': instance.experienceLevel,
  'country_id': instance.countryId,
  'city_id': instance.cityId,
  'profile_photo_url': instance.profilePicture,
  'status': instance.status,
  'approval_status': instance.approvalStatus,
};

const _$UserRoleEnumMap = {
  UserRole.user: 'user',
  UserRole.coach: 'coach',
  UserRole.admin: 'admin',
};
