import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Deep green header that fades into the app background.
///
/// The height comes from [child]; the gradient stops are relative, so a long
/// coach name or a two-line subtitle just makes the band taller and the fade
/// still ends on the app background.
class BandHeader extends StatelessWidget {
  const BandHeader({super.key, required this.child, this.fade = 40});

  final Widget child;
  final double fade;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: fade.h),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.bandTop,
            AppColors.bandMid,
            AppColors.bandDeep,
            AppColors.background,
          ],
          stops: [0.0, 0.40, 0.66, 1.0],
        ),
      ),
      child: child,
    );
  }
}
