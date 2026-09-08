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
  });
}

enum UserRole { user, coach }
