import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';

class UserProfileModel {
  const UserProfileModel({
    required this.fullName,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.language,
    required this.badges,
    required this.activePlans,
    required this.workoutsDone,
    required this.trainingHours,
    required this.walletBalance,
    required this.hasActiveSubscription,
    required this.hasUnreadNotifications,
    this.avatarAsset,
  });

  final String fullName;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final String language;
  final List<ProfileBadge> badges;
  final int activePlans;
  final int workoutsDone;
  final int trainingHours;
  final double walletBalance;
  final bool hasActiveSubscription;
  final bool hasUnreadNotifications;
  final String? avatarAsset;

  UserProfileModel copyWith({
    String? fullName,
    String? bio,
    String? email,
    String? phone,
    String? location,
    String? language,
    List<ProfileBadge>? badges,
    int? activePlans,
    int? workoutsDone,
    int? trainingHours,
    double? walletBalance,
    bool? hasActiveSubscription,
    bool? hasUnreadNotifications,
    String? avatarAsset,
  }) {
    return UserProfileModel(
      fullName: fullName ?? this.fullName,
      bio: bio ?? this.bio,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      language: language ?? this.language,
      badges: badges ?? this.badges,
      activePlans: activePlans ?? this.activePlans,
      workoutsDone: workoutsDone ?? this.workoutsDone,
      trainingHours: trainingHours ?? this.trainingHours,
      walletBalance: walletBalance ?? this.walletBalance,
      hasActiveSubscription: hasActiveSubscription ?? this.hasActiveSubscription,
      hasUnreadNotifications:
          hasUnreadNotifications ?? this.hasUnreadNotifications,
      avatarAsset: avatarAsset ?? this.avatarAsset,
    );
  }

  factory UserProfileModel.fromUser(UserEntity user) {
    return UserProfileModel(
      fullName: user.name,
      bio: user.goal ?? '',
      email: user.email ?? '',
      phone: user.phone,
      location: '',
      language: 'English',
      badges: [
        ProfileBadge(
          label: user.goal ?? 'Member',
          kind: ProfileBadgeKind.primary,
        ),
      ],
      activePlans: 0,
      workoutsDone: 0,
      trainingHours: 0,
      walletBalance: 0,
      hasActiveSubscription: false,
      hasUnreadNotifications: false,
    );
  }
}

enum ProfileBadgeKind { primary, tertiary }

class ProfileBadge {
  const ProfileBadge({required this.label, required this.kind});

  final String label;
  final ProfileBadgeKind kind;
}
