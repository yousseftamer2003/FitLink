import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends UserEntity {
  UserModel({
    required super.id,
    @JsonKey(name: 'full_name') required super.name,
    super.email,
    @JsonKey(name: 'phone_number') required super.phone,
    @JsonKey(unknownEnumValue: UserRole.user) required super.role,
    super.gender,
    @JsonKey(name: 'date_of_birth') super.birthDate,
    @JsonKey(name: 'height_cm') super.height,
    @JsonKey(name: 'weight_kg') super.weight,
    super.goal,
    @JsonKey(name: 'experience_level') super.experienceLevel,
    @JsonKey(name: 'country_id') super.countryId,
    @JsonKey(name: 'city_id') super.cityId,
    @JsonKey(name: 'profile_photo_url') super.profilePicture,
    super.status,
    @JsonKey(name: 'approval_status') super.approvalStatus,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // A member who signed up with Google has no phone number yet; the screens
    // that show one expect an empty string rather than a missing value.
    final normalized = Map<String, dynamic>.from(json);
    normalized['phone_number'] ??= '';

    return _$UserModelFromJson(normalized);
  }
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
