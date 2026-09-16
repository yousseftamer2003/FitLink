class UserEntity {
  final String id;
  final String name;
  final String? email;
  final String phone;
  final UserRole role;
  final String? gender;
  final String? birthDate;
  final double? height;
  final double? weight;
  final String? goal;
  final String? experienceLevel;
  final int? countryId;
  final int? cityId;
  final String? profilePicture;
  final String? status;
  final String? approvalStatus;

  UserEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    this.email,
    this.gender,
    this.birthDate,
    this.height,
    this.weight,
    this.goal,
    this.experienceLevel,
    this.countryId,
    this.cityId,
    this.profilePicture,
    this.status,
    this.approvalStatus,
  });
}

enum UserRole { user, coach, admin }
