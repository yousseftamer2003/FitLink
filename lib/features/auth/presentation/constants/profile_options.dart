import 'package:fitlink_user/l10n/generated/app_localizations.dart';

/// One choice in a profile dropdown.
///
/// [value] is what the API stores and [label] is what the member reads, so the
/// sign-up form and the profile-completion screen can never drift apart on the
/// strings the backend validates.
class ProfileOption {
  const ProfileOption({required this.value, required this.label});

  final String value;
  final String label;
}

List<ProfileOption> genderOptions(AppLocalizations l10n) => [
  ProfileOption(value: 'male', label: l10n.authMale),
  ProfileOption(value: 'female', label: l10n.authFemale),
];

List<ProfileOption> goalOptions(AppLocalizations l10n) => [
  ProfileOption(value: 'Lose Weight', label: l10n.authGoalLoseWeight),
  ProfileOption(value: 'Build muscle', label: l10n.authGoalBuildMuscle),
  ProfileOption(value: 'Stay Fit', label: l10n.authGoalStayFit),
  ProfileOption(value: 'Endurance', label: l10n.authGoalEndurance),
];

List<ProfileOption> experienceLevelOptions(AppLocalizations l10n) => [
  ProfileOption(value: 'beginner', label: l10n.authLevelBeginner),
  ProfileOption(value: 'intermediate', label: l10n.authLevelIntermediate),
  ProfileOption(value: 'advanced', label: l10n.authLevelAdvanced),
];

/// The label to show for a stored value, or null when nothing is selected.
String? labelForProfileValue(List<ProfileOption> options, String? value) {
  if (value == null) return null;
  for (final option in options) {
    if (option.value == value) return option.label;
  }
  return value;
}
