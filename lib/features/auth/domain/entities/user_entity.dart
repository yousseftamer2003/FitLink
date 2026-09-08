class UserEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final String gender;
  final String birthDate;
  final double height;
  final double weight;
  final String goal;
  final String experienceLevel;
  final int? countryId;
  final int? cityId;
  final String? profilePicture;

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.gender,
    required this.birthDate,
    required this.height,
    required this.weight,
    required this.goal,
    required this.experienceLevel,
    this.countryId,
    this.cityId,
    this.profilePicture,
  });
}

enum UserRole { user, coach }
