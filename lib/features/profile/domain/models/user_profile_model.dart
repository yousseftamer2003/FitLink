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
}

enum ProfileBadgeKind { primary, tertiary }

class ProfileBadge {
  const ProfileBadge({required this.label, required this.kind});

  final String label;
  final ProfileBadgeKind kind;
}
