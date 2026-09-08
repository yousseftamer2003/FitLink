// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_body_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequestBodyModel _$RegisterRequestBodyModelFromJson(
  Map<String, dynamic> json,
) => RegisterRequestBodyModel(
  name: json['full_name'] as String,
  email: json['email'] as String,
  password: json['password'] as String,
  confirmPassword: json['password_confirmation'] as String,
  phone: json['phone_number'] as String,
  gender: json['gender'] as String,
  birthDate: json['date_of_birth'] as String,
  height: (json['height_cm'] as num).toDouble(),
  weight: (json['weight_kg'] as num).toDouble(),
  goal: json['goal'] as String,
  experienceLevel: json['experience_level'] as String,
);

Map<String, dynamic> _$RegisterRequestBodyModelToJson(
  RegisterRequestBodyModel instance,
) => <String, dynamic>{
  'full_name': instance.name,
  'email': instance.email,
  'password': instance.password,
  'password_confirmation': instance.confirmPassword,
  'phone_number': instance.phone,
  'gender': instance.gender,
  'date_of_birth': instance.birthDate,
  'height_cm': instance.height,
  'weight_kg': instance.weight,
  'goal': instance.goal,
  'experience_level': instance.experienceLevel,
};
