import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/app_image.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/core/widgets/rtl_mirror.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:fitlink_user/features/profile/domain/models/user_profile_model.dart';
import 'package:fitlink_user/features/profile/domain/repositories/profile_repository.dart';
import 'package:fitlink_user/features/profile/presentation/constants/profile_assets.dart';
import 'package:fitlink_user/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:fitlink_user/features/profile/presentation/widgets/profile_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fitlink_user/core/widgets/app_snackbar.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const _bioMaxLength = 300;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _locationController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileCubit>().state.maybeWhen(
      success: (user, _, _) => user,
      orElse: () => null,
    );
    final profile = user == null
        ? const UserProfileModel(
            fullName: '',
            bio: '',
            email: '',
            phone: '',
            location: '',
            language: 'English',
            badges: [],
            activePlans: 0,
            workoutsDone: 0,
            trainingHours: 0,
            walletBalance: 0,
            hasActiveSubscription: false,
            hasUnreadNotifications: false,
          )
        : UserProfileModel.fromUser(user);
    _nameController = TextEditingController(text: profile.fullName);
    _emailController = TextEditingController(text: profile.email);
    _phoneController = TextEditingController(text: profile.phone);
    _locationController = TextEditingController(text: profile.location);
    _bioController = TextEditingController(text: profile.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const empty = UserProfileModel(
      fullName: '',
      bio: '',
      email: '',
      phone: '',
      location: '',
      language: 'English',
      badges: [],
      activePlans: 0,
      workoutsDone: 0,
      trainingHours: 0,
      walletBalance: 0,
      hasActiveSubscription: false,
      hasUnreadNotifications: false,
    );
    final profile = context.read<ProfileCubit>().state.maybeWhen(
          success: (user, _, _) => UserProfileModel.fromUser(user),
          orElse: () => empty,
        );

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
                    onPressed: () => context.pop(),
                    icon: RtlMirror(
                      child: AuthIcon(
                        assetPath: AuthAssets.back,
                        width: 16.w,
                        height: 16.w,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      context.l10n.profileEditTitle,
                      style: Styles.brandLabel,
                    ),
                  ),
                  if (profile.avatarAsset != null)
                    Container(
                      width: 40.w,
                      height: 40.w,
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primaryContainer,
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: AppImage(
                          profile.avatarAsset!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 32.h),
                children: [
                  Center(
                    child: SizedBox(
                      width: 128.w,
                      height: 128.w,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 128.w,
                            height: 128.w,
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.surfaceContainer,
                                width: 4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.onSurface.withValues(
                                    alpha: 0.1,
                                  ),
                                  blurRadius: 15,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: profile.avatarAsset != null
                                  ? AppImage(
                                      profile.avatarAsset!,
                                      fit: BoxFit.cover,
                                    )
                                  : ColoredBox(
                                      color: AppColors.surfaceContainerHigh,
                                      child: Icon(
                                        Icons.person_rounded,
                                        size: 48.sp,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                            ),
                          ),
                          Positioned(
                            right: 4.w,
                            bottom: 4.h,
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _showPhotoComingSoon,
                                customBorder: const CircleBorder(),
                                child: Ink(
                                  width: 44.w,
                                  height: 42.w,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      ProfileAssets.camera,
                                      width: 20.w,
                                      height: 18.h,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    profile.fullName,
                    textAlign: TextAlign.center,
                    style: Styles.titleLg,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    context.l10n.profileEditSubtitle,
                    textAlign: TextAlign.center,
                    style: Styles.bodyMd,
                  ),
                  SizedBox(height: 32.h),
                  ProfileFormField(
                    label: context.l10n.authFullName,
                    controller: _nameController,
                    suffixIconPath: ProfileAssets.fieldPerson,
                    keyboardType: TextInputType.name,
                  ),
                  SizedBox(height: 24.h),
                  ProfileFormField(
                    label: context.l10n.coachRegEmailLabel,
                    controller: _emailController,
                    suffixIconPath: ProfileAssets.fieldEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 24.h),
                  ProfileFormField(
                    label: context.l10n.authPhoneNumber,
                    controller: _phoneController,
                    suffixIconPath: ProfileAssets.fieldPhone,
                    keyboardType: TextInputType.phone,
                  ),
                  SizedBox(height: 24.h),
                  ProfileFormField(
                    label: context.l10n.profileLocation,
                    controller: _locationController,
                    suffixIconPath: ProfileAssets.fieldLocation,
                  ),
                  SizedBox(height: 24.h),
                  ProfileFormField(
                    label: context.l10n.commonBio,
                    controller: _bioController,
                    suffixIconPath: ProfileAssets.fieldBio,
                    maxLines: 5,
                    maxLength: _bioMaxLength,
                    showCounter: true,
                    keyboardType: TextInputType.multiline,
                  ),
                  SizedBox(height: 32.h),
                  PrimaryButton(
                    label: context.l10n.profileSaveChanges,
                    onPressed: _saveChanges,
                  ),
                  SizedBox(height: 16.h),
                  SizedBox(
                    width: double.infinity,
                    height: 48.h,
                    child: OutlinedButton(
                      onPressed: () => context.pop(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppColors.outlineVariant,
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        context.l10n.commonCancel,
                        style: Styles.labelLg.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPhotoComingSoon() {
    AppSnackbar.info(context, context.l10n.profilePhotoLater);
  }

  void _saveChanges() {
    FocusScope.of(context).unfocus();
    context.read<ProfileCubit>().update(
      UpdateUserProfileInput(
        fullName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        goal: _bioController.text.trim(),
      ),
    );
    context.pop();
  }
}
