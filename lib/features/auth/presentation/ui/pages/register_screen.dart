import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_top_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Values stay in English because they are sent to the API.
  List<_RegisterOption> _genderOptions(AppLocalizations l10n) => [
        _RegisterOption(value: 'male', label: l10n.authMale),
        _RegisterOption(value: 'female', label: l10n.authFemale),
      ];

  List<_RegisterOption> _goalOptions(AppLocalizations l10n) => [
        _RegisterOption(value: 'Lose Weight', label: l10n.authGoalLoseWeight),
        _RegisterOption(value: 'Build muscle', label: l10n.authGoalBuildMuscle),
        _RegisterOption(value: 'Stay Fit', label: l10n.authGoalStayFit),
        _RegisterOption(value: 'Endurance', label: l10n.authGoalEndurance),
      ];

  List<_RegisterOption> _experienceLevelOptions(AppLocalizations l10n) => [
        _RegisterOption(value: 'beginner', label: l10n.authLevelBeginner),
        _RegisterOption(
          value: 'intermediate',
          label: l10n.authLevelIntermediate,
        ),
        _RegisterOption(value: 'advanced', label: l10n.authLevelAdvanced),
      ];

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;

  // String _countryCode = '+20';
  String? _gender;
  DateTime? _birthDate;
  String? _goal;
  String? _experienceLevel;
  bool _acceptedTerms = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _heightController = TextEditingController();
    _weightController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  String get _birthDateLabel {
    final date = _birthDate;
    if (date == null) return '';
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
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
    required List<_RegisterOption> options,
    required String? selectedValue,
    required ValueChanged<String> onSelected,
  }) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Styles.titleLg),
                SizedBox(height: 12.h),
                ...options.map(
                  (option) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(option.label, style: Styles.bodyMd),
                    trailing: selectedValue == option.value
                        ? const Icon(
                            Icons.check_rounded,
                            color: AppColors.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(option.value),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (selected != null) {
      onSelected(selected);
    }
  }

  // Future<void> _pickCountryCode() async {
  //   const codes = ['+971', '+20', '+966', '+974', '+965'];
  //   final selected = await showModalBottomSheet<String>(
  //     context: context,
  //     backgroundColor: AppColors.surfaceContainerLowest,
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
  //     ),
  //     builder: (context) {
  //       return SafeArea(
  //         child: Padding(
  //           padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text('Country code', style: Styles.titleLg),
  //               SizedBox(height: 12.h),
  //               ...codes.map(
  //                 (code) => ListTile(
  //                   contentPadding: EdgeInsets.zero,
  //                   title: Text(code, style: Styles.bodyMd),
  //                   trailing: _countryCode == code
  //                       ? const Icon(
  //                           Icons.check_rounded,
  //                           color: AppColors.primary,
  //                         )
  //                       : null,
  //                   onTap: () => Navigator.of(context).pop(code),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  //   if (selected != null) {
  //     setState(() => _countryCode = selected);
  //   }
  // }

  String get _birthDateValue {
    final date = _birthDate;
    if (date == null) return '';
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _onRegister() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;
    final phoneNumber = _phoneController.text.replaceAll(' ', '');
    final height = double.tryParse(_heightController.text.trim());
    final weight = double.tryParse(_weightController.text.trim());

    if (name.isEmpty ||
        email.isEmpty ||
        phoneNumber.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty ||
        _gender == null ||
        _birthDate == null ||
        height == null ||
        weight == null ||
        _goal == null ||
        _experienceLevel == null) {
      _showMessage(context.l10n.authFillRequired);
      return;
    }

    if (password != confirmPassword) {
      _showMessage(context.l10n.authPasswordsMismatch);
      return;
    }

    if (!_acceptedTerms) {
      _showMessage(context.l10n.authAgreeTerms);
      return;
    }

    context.read<AuthCubit>().register(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      phone: phoneNumber,
      gender: _gender!,
      birthDate: _birthDateValue,
      height: height,
      weight: weight,
      goal: _goal!,
      experienceLevel: _experienceLevel!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.surfaceContainerLowest;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          registerSuccess: (_) {
            context.pushNamedAndRemoveUntil(Routes.home);
          },
          registerFailure: _showMessage,
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          registerLoading: () => true,
          orElse: () => false,
        );

        return Scaffold(
      backgroundColor: AppColors.background,
      body: AuthBackground(
        style: AuthBackgroundStyle.register,
        child: Column(
          children: [
            AuthTopBar(
              showBackButton: true,
              showLanguage: false,
              onBack: () => context.pop(),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
                child: AuthCard(
                  borderRadius: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.authCreateAccount,
                        style: Styles.authScreenTitle,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        context.l10n.authCreateAccountSubtitle,
                        style: Styles.authScreenSubtitle,
                      ),
                      SizedBox(height: 24.h),
                      AuthTextField(
                        label: context.l10n.authFullName,
                        hint: context.l10n.authNameHint,
                        controller: _nameController,
                        fillColor: fill,
                        height: 52,
                        keyboardType: TextInputType.name,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: context.l10n.authEmail,
                        hint: 'example@fitlink.com',
                        controller: _emailController,
                        fillColor: fill,
                        height: 52,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: context.l10n.authPhoneNumber,
                        hint: '01012345678',
                        controller: _phoneController,
                        fillColor: fill,
                        height: 52,
                        keyboardType: TextInputType.phone,
                      ),
                      // _PhoneNumberRow(
                      //   countryCode: _countryCode,
                      //   controller: _phoneController,
                      //   onCountryTap: _pickCountryCode,
                      // ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: context.l10n.authPassword,
                        hint: '••••••••',
                        controller: _passwordController,
                        fillColor: fill,
                        height: 52,
                        obscureText: true,
                      ),
                      SizedBox(height: 16.h),
                      AuthTextField(
                        label: context.l10n.authConfirmPassword,
                        hint: '••••••••',
                        controller: _confirmPasswordController,
                        fillColor: fill,
                        height: 52,
                        obscureText: true,
                      ),
                      SizedBox(height: 16.h),
                      AuthDropdownField(
                        label: context.l10n.authGender,
                        value: _labelFor(_genderOptions(context.l10n), _gender),
                        hint: context.l10n.authSelectGender,
                        onTap: () => _pickOption(
                          title: context.l10n.authGender,
                          options: _genderOptions(context.l10n),
                          selectedValue: _gender,
                          onSelected: (value) =>
                              setState(() => _gender = value),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      AuthDropdownField(
                        label: context.l10n.authDateOfBirth,
                        value: _birthDate == null ? null : _birthDateLabel,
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
                        value: _labelFor(_goalOptions(context.l10n), _goal),
                        hint: context.l10n.authSelectGoal,
                        onTap: () => _pickOption(
                          title: context.l10n.authGoal,
                          options: _goalOptions(context.l10n),
                          selectedValue: _goal,
                          onSelected: (value) => setState(() => _goal = value),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      AuthDropdownField(
                        label: context.l10n.authExperienceLevel,
                        value: _labelFor(_experienceLevelOptions(context.l10n), _experienceLevel),
                        hint: context.l10n.authSelectExperience,
                        onTap: () => _pickOption(
                          title: context.l10n.authExperienceLevel,
                          options: _experienceLevelOptions(context.l10n),
                          selectedValue: _experienceLevel,
                          onSelected: (value) =>
                              setState(() => _experienceLevel = value),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      _TermsCheckbox(
                        accepted: _acceptedTerms,
                        onChanged: (value) {
                          setState(() => _acceptedTerms = value);
                        },
                      ),
                      SizedBox(height: 16.h),
                      AuthPrimaryButton(
                        label: context.l10n.authRegisterButton,
                        isLoading: isLoading,
                        onPressed: isLoading ? null : _onRegister,
                      ),
                      SizedBox(height: 24.h),
                      Divider(
                        color: AppColors.outlineVariant.withValues(alpha: 0.3),
                      ),
                      SizedBox(height: 24.h),
                      AuthLinkText(
                        prefix: context.l10n.authNoAccount,
                        link: context.l10n.authLogin,
                        onLinkTap: () {
                          context.pushReplacementNamed(Routes.login);
                        },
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
    );
  }

  String? _labelFor(List<_RegisterOption> options, String? value) {
    if (value == null) return null;
    for (final option in options) {
      if (option.value == value) return option.label;
    }
    return value;
  }
}

class _RegisterOption {
  const _RegisterOption({required this.value, required this.label});

  final String value;
  final String label;
}

/* class _PhoneNumberRow extends StatelessWidget {
  const _PhoneNumberRow({
    required this.countryCode,
    required this.controller,
    required this.onCountryTap,
  });

  final String countryCode;
  final TextEditingController controller;
  final VoidCallback onCountryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 4.h),
          child: Text(context.l10n.authPhoneNumber, style: Styles.authInputLabel),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onCountryTap,
                borderRadius: BorderRadius.circular(12.r),
                child: Ink(
                  width: 100.w,
                  height: 52.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          countryCode,
                          style: Styles.bodyMd.copyWith(
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.outline,
                        size: 18.sp,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: AuthTextField(
                label: '',
                hint: '50 123 4567',
                controller: controller,
                fillColor: AppColors.surfaceContainerLowest,
                height: 52,
                keyboardType: TextInputType.phone,
              ),
            ),
          ],
        ),
      ],
    );
  }
} */

class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({required this.accepted, required this.onChanged});

  final bool accepted;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => onChanged(!accepted),
          child: Container(
            width: 16.w,
            height: 16.w,
            margin: EdgeInsets.only(top: 4.h),
            decoration: BoxDecoration(
              color: accepted
                  ? AppColors.primary
                  : AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(4.r),
              border: Border.all(
                color: accepted ? AppColors.primary : AppColors.outlineVariant,
              ),
            ),
            child: accepted
                ? Icon(Icons.check, size: 12.sp, color: AppColors.onPrimary)
                : null,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: Styles.labelSm.copyWith(height: 1.6),
              children: [
                TextSpan(text: context.l10n.authTermsAgreePrefix),
                TextSpan(
                  text: context.l10n.authTermsAndConditions,
                  style: Styles.authLink.copyWith(fontSize: 12.sp),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
                TextSpan(text: context.l10n.authAnd),
                TextSpan(
                  text: context.l10n.authPrivacyPolicy,
                  style: Styles.authLink.copyWith(fontSize: 12.sp),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
                TextSpan(text: context.l10n.authTermsSuffix),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
