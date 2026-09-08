import 'package:json_annotation/json_annotation.dart';

part 'register_request_body_model.g.dart';

@JsonSerializable()
class RegisterRequestBodyModel {
  @JsonKey(name: 'full_name')
  final String name;
  final String email;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String confirmPassword;
  @JsonKey(name: 'phone_number')
  final String phone;
  final String gender;
  @JsonKey(name: 'date_of_birth')
  final String birthDate;
  @JsonKey(name: 'height_cm')
  final double height;
  @JsonKey(name: 'weight_kg')
  final double weight;
  final String goal;
  @JsonKey(name: 'experience_level')
  final String experienceLevel;

  RegisterRequestBodyModel({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.phone,
    required this.gender,
    required this.birthDate,
    required this.height,
    required this.weight,
    required this.goal,
    required this.experienceLevel,
  });

  Map<String, dynamic> toJson() => _$RegisterRequestBodyModelToJson(this);
}
