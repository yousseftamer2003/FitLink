import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_background.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_shared_widgets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_top_bar.dart';
import 'package:fitlink_user/l10n/generated/app_localizations.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fitlink_user/core/localization/specialization_names.dart';

class CoachRegisterScreen extends StatefulWidget {
  const CoachRegisterScreen({super.key});

  @override
  State<CoachRegisterScreen> createState() => _CoachRegisterScreenState();
}

class _CoachRegisterScreenState extends State<CoachRegisterScreen> {
  // Values stay in English because they are sent to the API.
  List<_CoachOption> _genderOptions(AppLocalizations l10n) => [
        _CoachOption(value: 'male', label: l10n.authMale),
        _CoachOption(value: 'female', label: l10n.authFemale),
      ];

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final TextEditingController _bioController;
  late final TextEditingController _yearsController;
  late final TextEditingController _priceController;
  late final TextEditingController _certificateTitleController;
  late final TextEditingController _certificateIssuerController;

  String? _gender;
  DateTime? _birthDate;
  bool _availableOnline = true;
  bool _availableInPerson = false;
  bool _acceptedTerms = false;
  String? _certificateImagePath;
  String? _certificateImageName;
  final Set<int> _selectedSpecializationIds = {};

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _bioController = TextEditingController();
    _yearsController = TextEditingController();
    _priceController = TextEditingController();
    _certificateTitleController = TextEditingController();
    _certificateIssuerController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<AuthCubit>().loadSpecializations();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _bioController.dispose();
    _yearsController.dispose();
    _priceController.dispose();
    _certificateTitleController.dispose();
    _certificateIssuerController.dispose();
    super.dispose();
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

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 25, now.month, now.day),
      firstDate: DateTime(now.year - 80),
      lastDate: DateTime(now.year - 18),
    );
    if (selected != null) {
      setState(() => _birthDate = selected);
    }
  }

  Future<void> _pickGender() async {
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
                Text(context.l10n.authGender, style: Styles.titleLg),
                SizedBox(height: 12.h),
                ..._genderOptions(context.l10n).map(
                  (option) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(option.label, style: Styles.bodyMd),
                    trailing: _gender == option.value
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
      setState(() => _gender = selected);
    }
  }

  Future<void> _pickCertificateImage() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file == null) return;
    setState(() {
      _certificateImagePath = file.path;
      _certificateImageName = file.name;
    });
  }

  void _onRegister() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.replaceAll(' ', '');
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;
    final certificateTitle = _certificateTitleController.text.trim();
    final email = _emailController.text.trim();
    final bio = _bioController.text.trim();
    final issuer = _certificateIssuerController.text.trim();
    final years = int.tryParse(_yearsController.text.trim());
    final monthlySubscription = double.tryParse(_priceController.text.trim());

    if (name.isEmpty ||
        phone.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty ||
        certificateTitle.isEmpty ||
        _certificateImagePath == null) {
      _showMessage(context.l10n.coachRegMissingFields);
      return;
    }

    if (_selectedSpecializationIds.isEmpty) {
      _showMessage(context.l10n.coachRegPickSpecialization);
      return;
    }

    if (monthlySubscription == null) {
      _showMessage(context.l10n.coachRegPriceRequired);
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

    context.read<AuthCubit>().registerCoach(
      name: name,
      phone: phone,
      password: password,
      confirmPassword: confirmPassword,
      email: email.isEmpty ? null : email,
      gender: _gender,
      birthDate: _birthDate == null ? null : _birthDateValue,
      bio: bio.isEmpty ? null : bio,
      yearsOfExperience: years,
      hourlyPrice: null,
      monthlySubscription: monthlySubscription,
      specializationIds: _selectedSpecializationIds.toList(),
      availableOnline: _availableOnline,
      availableInPerson: _availableInPerson,
      certificateTitle: certificateTitle,
      certificateIssuer: issuer.isEmpty ? null : issuer,
      certificateImagePath: _certificateImagePath!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.surfaceContainerLowest;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          registerCoachSuccess: (_) {
            _showMessage(
              context.l10n.coachRegSubmitted,
            );
            context.pushNamedAndRemoveUntil(Routes.login);
          },
          registerCoachFailure: _showMessage,
          specializationsFailure: _showMessage,
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          registerCoachLoading: () => true,
          orElse: () => false,
        );
        final specializationsLoading = state.maybeWhen(
          specializationsLoading: () => true,
          orElse: () => false,
        );
        final specializations = context.read<AuthCubit>().specializations;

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
                            context.l10n.coachRegTitle,
                            style: Styles.authScreenTitle,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            context.l10n.coachRegSubtitle,
                            style: Styles.authScreenSubtitle,
                          ),
                          SizedBox(height: 24.h),
                          AuthTextField(
                            label: context.l10n.authFullName,
                            hint: context.l10n.coachRegNameHint,
                            controller: _nameController,
                            fillColor: fill,
                            keyboardType: TextInputType.name,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.authPhoneNumber,
                            hint: '01012345678',
                            controller: _phoneController,
                            fillColor: fill,
                            keyboardType: TextInputType.phone,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.coachRegEmailLabel,
                            hint: 'name@example.com',
                            controller: _emailController,
                            fillColor: fill,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.authPassword,
                            hint: '••••••••',
                            controller: _passwordController,
                            fillColor: fill,
                            obscureText: true,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.authConfirmPassword,
                            hint: '••••••••',
                            controller: _confirmPasswordController,
                            fillColor: fill,
                            obscureText: true,
                          ),
                          SizedBox(height: 16.h),
                          AuthDropdownField(
                            label: context.l10n.authGender,
                            hint: context.l10n.authSelectGender,
                            value: _gender == 'male'
                                ? context.l10n.authMale
                                : _gender == 'female'
                                ? context.l10n.authFemale
                                : null,
                            onTap: _pickGender,
                          ),
                          SizedBox(height: 16.h),
                          AuthDropdownField(
                            label: context.l10n.authDateOfBirth,
                            hint: 'DD/MM/YYYY',
                            value: _birthDate == null ? null : _birthDateLabel,
                            onTap: _pickBirthDate,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.coachRegBio,
                            hint: context.l10n.coachRegBioHint,
                            controller: _bioController,
                            fillColor: fill,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.coachRegYears,
                            hint: '5',
                            controller: _yearsController,
                            fillColor: fill,
                            keyboardType: TextInputType.number,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.coachRegMonthly,
                            hint: '250 ${context.l10n.currencyEgp}',
                            controller: _priceController,
                            fillColor: fill,
                            keyboardType: TextInputType.number,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            context.l10n.coachRegSpecializations,
                            style: Styles.authInputLabel,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            context.l10n.coachRegSpecializationsHint,
                            style: Styles.authScreenSubtitle,
                          ),
                          SizedBox(height: 12.h),
                          if (specializationsLoading)
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.primary,
                                ),
                              ),
                            )
                          else if (specializations.isEmpty)
                            TextButton(
                              onPressed: () => context
                                  .read<AuthCubit>()
                                  .loadSpecializations(),
                              child: Text(
                                context.l10n.coachRegSpecializationsError,
                                style: Styles.authLink,
                              ),
                            )
                          else
                            Wrap(
                              spacing: 8.w,
                              runSpacing: 8.h,
                              children: specializations.map((item) {
                                final selected = _selectedSpecializationIds
                                    .contains(item.id);
                                return FilterChip(
                                  label: Text(context.specializationLabel(item)),
                                  selected: selected,
                                  showCheckmark: true,
                                  selectedColor: AppColors.primaryContainer,
                                  checkmarkColor: AppColors.onPrimaryContainer,
                                  labelStyle: Styles.labelLg.copyWith(
                                    color: selected
                                        ? AppColors.onPrimaryContainer
                                        : AppColors.onSurfaceVariant,
                                  ),
                                  backgroundColor:
                                      AppColors.surfaceContainerHigh,
                                  side: BorderSide(
                                    color: selected
                                        ? AppColors.primary
                                        : AppColors.outlineVariant,
                                  ),
                                  onSelected: (isSelected) {
                                    setState(() {
                                      if (isSelected) {
                                        _selectedSpecializationIds.add(item.id);
                                      } else {
                                        _selectedSpecializationIds
                                            .remove(item.id);
                                      }
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          SizedBox(height: 16.h),
                          _CoachToggleRow(
                            label: context.l10n.coachRegOnline,
                            value: _availableOnline,
                            onChanged: (value) {
                              setState(() => _availableOnline = value);
                            },
                          ),
                          SizedBox(height: 8.h),
                          _CoachToggleRow(
                            label: context.l10n.coachRegInPerson,
                            value: _availableInPerson,
                            onChanged: (value) {
                              setState(() => _availableInPerson = value);
                            },
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            context.l10n.coachRegCertificate,
                            style: Styles.authScreenSubtitle.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          AuthTextField(
                            label: context.l10n.coachRegCertTitle,
                            hint: context.l10n.coachRegCertTitleHint,
                            controller: _certificateTitleController,
                            fillColor: fill,
                          ),
                          SizedBox(height: 16.h),
                          AuthTextField(
                            label: context.l10n.coachRegIssuer,
                            hint: 'ISSA',
                            controller: _certificateIssuerController,
                            fillColor: fill,
                          ),
                          SizedBox(height: 16.h),
                          AuthDropdownField(
                            label: context.l10n.coachRegCertificate,
                            hint: _certificateImageName ?? context.l10n.coachRegUploadImage,
                            value: _certificateImageName,
                            onTap: _pickCertificateImage,
                          ),
                          SizedBox(height: 16.h),
                          _CoachTermsCheckbox(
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
                            color: AppColors.outlineVariant.withValues(
                              alpha: 0.3,
                            ),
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
}

class _CoachOption {
  const _CoachOption({required this.value, required this.label});

  final String value;
  final String label;
}

class _CoachToggleRow extends StatelessWidget {
  const _CoachToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: Styles.bodyMd),
      value: value,
      activeThumbColor: AppColors.primary,
      onChanged: onChanged,
    );
  }
}

class _CoachTermsCheckbox extends StatelessWidget {
  const _CoachTermsCheckbox({required this.accepted, required this.onChanged});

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
