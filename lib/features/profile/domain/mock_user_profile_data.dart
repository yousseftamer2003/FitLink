import 'package:fitlink_user/features/profile/domain/models/user_profile_model.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';

class MockUserProfileData {
  MockUserProfileData._();

  static const profile = UserProfileModel(
    fullName: 'Ahmed Khalid',
    bio: 'Dedicated to becoming the best version of myself',
    email: 'ahmed.khalid@fitlink.com',
    phone: '+971 50 123 4567',
    location: 'Dubai, UAE',
    language: 'English',
    badges: [
      ProfileBadge(label: 'Pro Member', kind: ProfileBadgeKind.primary),
      ProfileBadge(label: 'Early Adopter', kind: ProfileBadgeKind.tertiary),
    ],
    activePlans: 12,
    workoutsDone: 148,
    trainingHours: 42,
    walletBalance: 42.50,
    hasActiveSubscription: true,
    hasUnreadNotifications: true,
    avatarAsset: ProfileAssets.avatar,
  );
}
