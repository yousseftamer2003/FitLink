import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

/// Copies the coach public link and opens the system share sheet with it.
class ShareProfileLinkButton extends StatelessWidget {
  const ShareProfileLinkButton({super.key, required this.publicUrl});

  final String publicUrl;

  Future<void> _share(BuildContext context) async {
    final url = publicUrl.trim();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final box = context.findRenderObject() as RenderBox?;

    if (url.isEmpty) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.shareLinkUnavailable),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    await Clipboard.setData(ClipboardData(text: url));

    await SharePlus.instance.share(
      ShareParams(
        text: l10n.shareProfileMessage(url),
        subject: l10n.shareProfileSubject,
        sharePositionOrigin: box == null
            ? null
            : box.localToGlobal(Offset.zero) & box.size,
      ),
    );

    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.shareLinkCopied),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => _share(context),
        icon: Icon(Icons.ios_share_rounded, size: 18.sp),
        label: Text(context.l10n.shareProfileLink),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.primary),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }
}
