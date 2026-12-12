import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/profile/domain/profile_completion.dart';
import 'package:flutter/widgets.dart';

/// Where a member goes once the token is stored.
///
/// A member whose profile is missing the details the app runs on - the usual
/// case right after "Continue with Google", which only proves a name, an email
/// and a photo - finishes the profile first and then lands in the app. A
/// member with a complete profile goes straight in. Coaches keep their own
/// shell and their own flow.
void continueAfterAuthentication(BuildContext context, UserEntity user) {
  if (user.role == UserRole.coach) {
    context.pushNamedAndRemoveUntil(Routes.coachHome);
    return;
  }

  if (!ProfileCompletion.isComplete(user)) {
    context.pushNamedAndRemoveUntil(
      Routes.completeProfile,
      arguments: user,
    );
    return;
  }

  context.pushNamedAndRemoveUntil(Routes.home);
}
