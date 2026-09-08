import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends UserEntity {

  UserModel({
    required super.id,
    @JsonKey(name: 'full_name') required super.name,
    required super.email,
    @JsonKey(name: 'phone_number') required super.phone,
    required super.role,
    required super.gender,
    @JsonKey(name: 'date_of_birth') required super.birthDate,
    @JsonKey(name: 'height_cm') required super.height,
    @JsonKey(name: 'weight_kg') required super.weight,
    required super.goal,
    @JsonKey(name: 'experience_level') required super.experienceLevel,
    @JsonKey(name: 'country_id') super.countryId,
    @JsonKey(name: 'city_id') super.cityId,
    @JsonKey(name: 'profile_photo_url') super.profilePicture,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}