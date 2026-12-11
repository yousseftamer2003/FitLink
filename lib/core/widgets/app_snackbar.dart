import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// The three tones the app uses for its in-app messages.
enum AppSnackbarType { success, error, info }

/// One place for every success / error / info message in the app.
///
/// Shows a rounded banner with an icon and a short line, floating above the
/// bottom bar, animated in and out. Brand green means it worked, red means it
/// did not, the dark tone is neutral information.
class AppSnackbar {
  AppSnackbar._();

  static void success(BuildContext context, String message) =>
      _show(context, message, AppSnackbarType.success);

  static void error(BuildContext context, String message) =>
      _show(context, message, AppSnackbarType.error);

  static void info(BuildContext context, String message) =>
      _show(context, message, AppSnackbarType.info);

  static void _show(
    BuildContext context,
    String message,
    AppSnackbarType type,
  ) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    showOn(messenger, message, type);
  }

  /// The same banner for callers that have no BuildContext, such as a push that
  /// arrives while the app is open.
  static void showOn(
    ScaffoldMessengerState messenger,
    String message,
    AppSnackbarType type,
  ) {
    final text = message.trim();
    if (text.isEmpty) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: AppSnackbarBanner(message: text, type: type),
          backgroundColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          duration: const Duration(seconds: 3),
          dismissDirection: DismissDirection.horizontal,
        ),
      );
  }
}

/// The visual of a single message. Kept public so a screen can drop it in
/// anywhere it already owns its layout.
class AppSnackbarBanner extends StatefulWidget {
  const AppSnackbarBanner({
    super.key,
    required this.message,
    this.type = AppSnackbarType.success,
  });

  final String message;
  final AppSnackbarType type;

  @override
  State<AppSnackbarBanner> createState() => _AppSnackbarBannerState();
}

class _AppSnackbarBannerState extends State<AppSnackbarBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _fade = Tween<double>(begin: 0, end: 1).animate(curve);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.22),
      end: Offset.zero,
    ).animate(curve);
    _scale = Tween<double>(begin: 0.96, end: 1).animate(curve);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = _paletteFor(widget.type);

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: Semantics(
            liveRegion: true,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: palette.background,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: palette.background.withValues(alpha: 0.32),
                    blurRadius: 22,
                    spreadRadius: -4,
                    offset: Offset(0, 10.h),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 34.w,
                    height: 34.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(palette.icon, color: Colors.white, size: 19.sp),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      widget.message,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 20 / 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _SnackbarPalette _paletteFor(AppSnackbarType type) {
    switch (type) {
      case AppSnackbarType.success:
        return const _SnackbarPalette(
          background: AppColors.primary,
          icon: Icons.check_rounded,
        );
      case AppSnackbarType.error:
        return const _SnackbarPalette(
          background: AppColors.error,
          icon: Icons.close_rounded,
        );
      case AppSnackbarType.info:
        return const _SnackbarPalette(
          background: AppColors.inverseSurface,
          icon: Icons.info_outline_rounded,
        );
    }
  }
}

class _SnackbarPalette {
  const _SnackbarPalette({required this.background, required this.icon});

  final Color background;
  final IconData icon;
}
