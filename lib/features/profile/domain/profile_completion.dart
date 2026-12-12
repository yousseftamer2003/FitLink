import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';

/// The profile details a member must have before the app's main shell opens.
///
/// An account created by "Continue with Google" arrives with a name, an email
/// and a photo, and nothing else: no phone, no gender, no birth date, no body
/// metrics and no goal. A member like that finishes the profile first, then
/// lands in the app, instead of opening the home screen with half a profile.
enum ProfileField {
  phone,
  gender,
  birthDate,
  height,
  weight,
  goal,
  experienceLevel,
}

class ProfileCompletion {
  const ProfileCompletion._();

  /// Every field a complete member profile carries. The order matches the
  /// order the completion screen asks for them.
  static const List<ProfileField> requiredFields = ProfileField.values;

  /// The fields this member still has to fill, in screen order.
  static List<ProfileField> missingFields(UserEntity user) {
    final missing = <ProfileField>[];

    if (user.phone.trim().isEmpty) {
      missing.add(ProfileField.phone);
    }
    if ((user.gender ?? '').trim().isEmpty) {
      missing.add(ProfileField.gender);
    }
    if ((user.birthDate ?? '').trim().isEmpty) {
      missing.add(ProfileField.birthDate);
    }
    if (user.height == null || user.height! <= 0) {
      missing.add(ProfileField.height);
    }
    if (user.weight == null || user.weight! <= 0) {
      missing.add(ProfileField.weight);
    }
    if ((user.goal ?? '').trim().isEmpty) {
      missing.add(ProfileField.goal);
    }
    if ((user.experienceLevel ?? '').trim().isEmpty) {
      missing.add(ProfileField.experienceLevel);
    }

    return missing;
  }

  static bool isComplete(UserEntity user) => missingFields(user).isEmpty;
}
