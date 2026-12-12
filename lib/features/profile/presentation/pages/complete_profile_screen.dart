import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/app_snackbar.dart';
import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/auth/presentation/constants/profile_options.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_top_bar.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/profile_option_sheet.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// The screen a member lands on when their account is missing the details the
/// app runs on, which is the usual case right after "Continue with Google":
/// Google proves the name and the email, and the member fills in the rest here
/// before the main shell opens.
class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key, this.user});

  /// What the API already knows about the member. Null only when the route was
  /// opened without it; the form then starts empty.
  final UserEntity? user;

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  late final TextEditingController _phoneController;
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;

  String? _gender;
  String? _goal;
  String? _experienceLevel;
  DateTime? _birthDate;

  @override
  void initState() {
    super.initState();
    final user = widget.user;

    _phoneController = TextEditingController(text: user?.phone ?? '');
    _heightController = TextEditingController(
      text: _numberText(user?.height),
    );
    _weightController = TextEditingController(
      text: _numberText(user?.weight),
    );

    _gender = user?.gender;
    _goal = user?.goal;
    _experienceLevel = user?.experienceLevel;
    _birthDate = DateTime.tryParse(user?.birthDate ?? '');
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  /// 175.0 reads as "175" in the field; 62.5 keeps its decimal.
  static String _numberText(double? value) {
    if (value == null || value <= 0) return '';
    return value == value.roundToDouble()
        ? value.round().toString()
        : value.toString();
  }

  String get _birthDateLabel {
    final date = _birthDate;
    if (date == null) return '';
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  String get _birthDateValue {
    final date = _birthDate;
    if (date == null) return '';
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 18, now.month, now.day),
      firstDate: DateTime(now.year - 80),
      lastDate: DateTime(now.year - 13),
    );
    if (selected != null) {
      setState(() => _birthDate = selected);
    }
  }

  Future<void> _pickOption({
    required String title,
    required List<ProfileOption> options,
    required String? selectedValue,
    required ValueChanged<String> onSelected,
  }) async {
    final selected = await showProfileOptionSheet(
      context: context,
      title: title,
      options: options,
      selectedValue: selectedValue,
    );
    if (selected != null) {
      onSelected(selected);
    }
  }

  void _onSave() {
    FocusScope.of(context).unfocus();

    final phone = _phoneController.text.replaceAll(' ', '').trim();
    final height = double.tryParse(_heightController.text.trim());
    final weight = double.tryParse(_weightController.text.trim());

    if (phone.isEmpty ||
        _gender == null ||
        _birthDate == null ||
        height == null ||
        weight == null ||
        _goal == null ||
        _experienceLevel == null) {
      AppSnackbar.error(context, context.l10n.authFillRequired);
      return;
    }

    context.read<ProfileCubit>().update(
      UpdateUserProfileInput(
        phone: phone,
        gender: _gender,
        birthDate: _birthDateValue,
        height: height,
        weight: weight,
        goal: _goal,
        experienceLevel: _experienceLevel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.surfaceContainerLowest;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          logoutSuccess: () {
            context.pushNamedAndRemoveUntil(Routes.login);
          },
          logoutFailure: (message) => AppSnackbar.error(context, message),
        );
      },
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (_, _, _) {
              context.pushNamedAndRemoveUntil(Routes.home);
            },
            failure: (message) => AppSnackbar.error(context, message),
          );
        },
        builder: (context, state) {
          final isSaving = state.maybeWhen(
            saving: () => true,
            orElse: () => false,
          );

          return Scaffold(
            backgroundColor: AppColors.background,
            body: AuthBackground(
              style: AuthBackgroundStyle.register,
              child: Column(
                children: [
                  const AuthTopBar(showLanguage: false),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
                      child: AuthCard(
                        borderRadius: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.profileCompleteTitle,
                              style: Styles.authScreenTitle,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              context.l10n.profileCompleteSubtitle,
                              style: Styles.authScreenSubtitle,
                            ),
                            SizedBox(height: 24.h),
                            AuthTextField(
                              label: context.l10n.authPhoneNumber,
                              hint: '01012345678',
                              controller: _phoneController,
                              fillColor: fill,
                              height: 52,
                              keyboardType: TextInputType.phone,
                            ),
                            SizedBox(height: 16.h),
                            AuthDropdownField(
                              label: context.l10n.authGender,
                              value: labelForProfileValue(
                                genderOptions(context.l10n),
                                _gender,
                              ),
                              hint: context.l10n.authSelectGender,
                              onTap: () => _pickOption(
                                title: context.l10n.authGender,
                                options: genderOptions(context.l10n),
                                selectedValue: _gender,
                                onSelected: (value) =>
                                    setState(() => _gender = value),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            AuthDropdownField(
                              label: context.l10n.authDateOfBirth,
                              value: _birthDate == null
                                  ? null
                                  : _birthDateLabel,
                              hint: 'DD/MM/YYYY',
                              onTap: _pickBirthDate,
                            ),
                            SizedBox(height: 16.h),
                            Row(
                              children: [
                                Expanded(
                                  child: AuthTextField(
                                    label: context.l10n.authHeightCm,
                                    hint: '175',
                                    controller: _heightController,
                                    fillColor: fill,
                                    height: 52,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: AuthTextField(
                                    label: context.l10n.authWeightKg,
                                    hint: '70',
                                    controller: _weightController,
                                    fillColor: fill,
                                    height: 52,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                            AuthDropdownField(
                              label: context.l10n.authGoal,
                              value: labelForProfileValue(
                                goalOptions(context.l10n),
                                _goal,
                              ),
                              hint: context.l10n.authSelectGoal,
                              onTap: () => _pickOption(
                                title: context.l10n.authGoal,
                                options: goalOptions(context.l10n),
                                selectedValue: _goal,
                                onSelected: (value) =>
                                    setState(() => _goal = value),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            AuthDropdownField(
                              label: context.l10n.authExperienceLevel,
                              value: labelForProfileValue(
                                experienceLevelOptions(context.l10n),
                                _experienceLevel,
                              ),
                              hint: context.l10n.authSelectExperience,
                              onTap: () => _pickOption(
                                title: context.l10n.authExperienceLevel,
                                options: experienceLevelOptions(context.l10n),
                                selectedValue: _experienceLevel,
                                onSelected: (value) =>
                                    setState(() => _experienceLevel = value),
                              ),
                            ),
                            SizedBox(height: 24.h),
                            AuthPrimaryButton(
                              label: context.l10n.profileCompleteSave,
                              isLoading: isSaving,
                              onPressed: isSaving ? null : _onSave,
                            ),
                            SizedBox(height: 8.h),
                            Center(
                              child: TextButton(
                                onPressed: isSaving
                                    ? null
                                    : () => context
                                          .read<AuthCubit>()
                                          .logout(),
                                child: Text(
                                  context.l10n.profileLogout,
                                  style: Styles.authLink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
