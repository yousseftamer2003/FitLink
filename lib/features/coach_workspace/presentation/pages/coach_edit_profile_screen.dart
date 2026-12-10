import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_text_field.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoachEditProfileScreen extends StatefulWidget {
  const CoachEditProfileScreen({super.key});

  @override
  State<CoachEditProfileScreen> createState() => _CoachEditProfileScreenState();
}

class _CoachEditProfileScreenState extends State<CoachEditProfileScreen> {
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _email;
  late final TextEditingController _bio;
  late final TextEditingController _years;
  late final TextEditingController _hourly;
  late final TextEditingController _monthly;
  late final TextEditingController _days;
  late final TextEditingController _skills;
  late bool _online;
  late bool _inPerson;

  @override
  void initState() {
    super.initState();
    final profile = context.read<CoachWorkspaceCubit>().state.profile;
    _name = TextEditingController(text: profile.name);
    _phone = TextEditingController(text: profile.phone);
    _email = TextEditingController(text: profile.email);
    _bio = TextEditingController(text: profile.bio);
    _years = TextEditingController(text: '${profile.yearsOfExperience}');
    _hourly = TextEditingController(text: profile.hourlyPrice.toStringAsFixed(0));
    _monthly =
        TextEditingController(text: profile.monthlyPrice.toStringAsFixed(0));
    _days = TextEditingController(text: profile.availabilityDays);
    _skills = TextEditingController(text: profile.skills.join(', '));
    _online = profile.availableOnline;
    _inPerson = profile.availableInPerson;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _bio.dispose();
    _years.dispose();
    _hourly.dispose();
    _monthly.dispose();
    _days.dispose();
    _skills.dispose();
    super.dispose();
  }

  void _save() {
    final current = context.read<CoachWorkspaceCubit>().state.profile;
    context.read<CoachWorkspaceCubit>().updateProfile(
          current.copyWith(
            name: _name.text.trim(),
            phone: _phone.text.trim(),
            email: _email.text.trim(),
            bio: _bio.text.trim(),
            yearsOfExperience: int.tryParse(_years.text.trim()) ??
                current.yearsOfExperience,
            hourlyPrice:
                double.tryParse(_hourly.text.trim()) ?? current.hourlyPrice,
            monthlyPrice:
                double.tryParse(_monthly.text.trim()) ?? current.monthlyPrice,
            availableOnline: _online,
            availableInPerson: _inPerson,
            availabilityDays: _days.text.trim(),
            skills: _skills.text
                .split(',')
                .map((s) => s.trim())
                .where((s) => s.isNotEmpty)
                .toList(),
          ),
        );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.surfaceContainerLowest;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: context.pop,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  Expanded(
                    child: Text(context.l10n.epTitle, style: Styles.headlineMd),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                children: [
                  Text(
                    context.l10n.epSubtitle,
                    style: Styles.bodyMd,
                  ),
                  SizedBox(height: 16.h),
                  AuthTextField(
                    label: context.l10n.epFullName,
                    controller: _name,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.epPhone,
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.commonEmail,
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.commonBio,
                    controller: _bio,
                    fillColor: fill,
                    height: 96,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.epYears,
                    controller: _years,
                    keyboardType: TextInputType.number,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.epHourlyPrice,
                    controller: _hourly,
                    keyboardType: TextInputType.number,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.epMonthlyPrice,
                    controller: _monthly,
                    keyboardType: TextInputType.number,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.epAvailability,
                    controller: _days,
                    fillColor: fill,
                  ),
                  SizedBox(height: 12.h),
                  AuthTextField(
                    label: context.l10n.epSkills,
                    controller: _skills,
                    fillColor: fill,
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                    context.l10n.coachRegOnline,
                    style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
                  ),
                    value: _online,
                    activeThumbColor: AppColors.primary,
                    onChanged: (value) => setState(() => _online = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                    context.l10n.coachRegInPerson,
                    style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
                  ),
                    value: _inPerson,
                    activeThumbColor: AppColors.primary,
                    onChanged: (value) => setState(() => _inPerson = value),
                  ),
                  SizedBox(height: 24.h),
                  PrimaryButton(label: context.l10n.epSaveProfile, onPressed: _save),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
