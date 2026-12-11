import 'dart:io';

import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/app_image.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:fitlink_user/features/chat/presentation/cubit/chat_thread_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fitlink_user/core/helpers/extensions.dart';

class ChatThreadScreen extends StatefulWidget {
  const ChatThreadScreen({super.key, required this.args});

  final ChatThreadArgs args;

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final position = _scroll.position;
    if (!position.hasContentDimensions || position.maxScrollExtent <= 0) return;
    if (position.maxScrollExtent - position.pixels < 80) {
      context.read<ChatThreadCubit>().loadOlder();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<ChatThreadCubit, ChatThreadState>(
          builder: (context, state) {
            return state.when(
              initial: () => const AsyncLoadingView(),
              loading: () => const AsyncLoadingView(),
              failure: (message, code) => AsyncErrorView(
                message: code?.resolve(context.l10n) ?? message,
                onRetry: () => context.read<ChatThreadCubit>().open(widget.args),
              ),
              ready:
                  (
                    currentUserId,
                    peerName,
                    messages,
                    conversation,
                    receiverId,
                    peerPhotoUrl,
                    sending,
                    sendError,
                    liveError,
                    currentPage,
                    lastPage,
                    loadingOlder,
                    sendErrorCode,
                  ) {
                    return Column(
                      children: [
                        _Header(name: peerName, photoUrl: peerPhotoUrl),
                        if (liveError != null)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              context.l10n.chatLivePaused,
                              style: Styles.labelSm,
                            ),
                          ),
                        Expanded(
                          child: messages.isEmpty
                              ? Center(
                                  child: Text(
                                    context.l10n.chatSayHello(peerName),
                                    style: Styles.bodyMd,
                                  ),
                                )
                              : ListView.builder(
                                  controller: _scroll,
                                  reverse: true,
                                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 8.h),
                                  itemCount: messages.length + (loadingOlder ? 1 : 0),
                                  itemBuilder: (context, index) {
                                    if (loadingOlder && index == messages.length) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(vertical: 12.h),
                                        child: const Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                    }
                                    final message = messages[index];
                                    return _MessageBubble(
                                      message: message,
                                      mine: message.senderId == currentUserId,
                                    );
                                  },
                                ),
                        ),
                        if (sendError != null || sendErrorCode != null)
                          Padding(
                            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 4.h),
                            child: Text(
                              sendErrorCode?.resolve(context.l10n) ??
                                  sendError ??
                                  '',
                              style: Styles.labelSm.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        _Composer(
                          controller: _controller,
                          sending: sending,
                          onSend: () async {
                            final text = _controller.text;
                            await context.read<ChatThreadCubit>().sendText(text);
                            if (!context.mounted) return;
                            final failed = context.read<ChatThreadCubit>().state.maybeWhen(
                              ready: (
                                currentUserId,
                                peerName,
                                messages,
                                conversation,
                                receiverId,
                                peerPhotoUrl,
                                sending,
                                sendError,
                                liveError,
                                currentPage,
                                lastPage,
                                loadingOlder,
                                sendErrorCode,
                              ) =>
                                  sendError != null || sendErrorCode != null,
                              orElse: () => false,
                            );
                            if (!failed) _controller.clear();
                          },
                          onImage: sending ? null : () => _pickImage(context),
                        ),
                      ],
                    );
                  },
            );
          },
        ),
      ),
    );
  }

  Future<void> _pickImage(BuildContext context) async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null || !context.mounted) return;
    final length = await File(file.path).length();
    if (!context.mounted) return;
    if (length > 5 * 1024 * 1024) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.chatPhotoTooLarge),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final caption = _controller.text.trim();
    await context.read<ChatThreadCubit>().sendImage(
      file.path,
      caption: caption.isEmpty ? null : caption,
    );
    if (!context.mounted) return;
    final failed = context.read<ChatThreadCubit>().state.maybeWhen(
      ready: (
        currentUserId,
        peerName,
        messages,
        conversation,
        receiverId,
        peerPhotoUrl,
        sending,
        sendError,
        liveError,
        currentPage,
        lastPage,
        loadingOlder,
        sendErrorCode,
      ) =>
          sendError != null || sendErrorCode != null,
      orElse: () => true,
    );
    if (!failed) _controller.clear();
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.name, this.photoUrl});

  final String name;
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(4.w, 4.h, 16.w, 8.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          CircleAvatar(
            radius: 18.r,
            backgroundColor: AppColors.surfaceContainerHigh,
            child: photoUrl != null && photoUrl!.isNotEmpty
                ? ClipOval(child: AppImage(photoUrl!, width: 36.r, height: 36.r))
                : Icon(Icons.person_rounded, color: AppColors.primary, size: 18.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(child: Text(name, style: Styles.titleLg)),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.mine});

  final ChatMessageEntity message;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final time = message.createdAt.length >= 16
        ? message.createdAt.substring(11, 16)
        : message.createdAt;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        constraints: BoxConstraints(maxWidth: 280.w),
        decoration: BoxDecoration(
          color: mine ? AppColors.primary : AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.type == ChatContentType.image &&
                message.attachmentUrl != null &&
                message.attachmentUrl!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: AppImage(
                  message.attachmentUrl!,
                  width: 220.w,
                  height: 160.h,
                ),
              ),
            if (message.preview.isNotEmpty &&
                !(message.type == ChatContentType.image && message.preview == context.l10n.chatPhoto))
              Text(
                message.preview,
                style: Styles.bodyMd.copyWith(
                  color: mine ? AppColors.onPrimary : AppColors.onSurface,
                ),
              ),
            SizedBox(height: 4.h),
            Text(
              mine && message.isRead
                ? context.l10n.chatSeen(time)
                : time,
              style: Styles.labelSm.copyWith(
                color: mine
                    ? AppColors.onPrimary.withValues(alpha: 0.8)
                    : AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.sending,
    required this.onSend,
    required this.onImage,
  });

  final TextEditingController controller;
  final bool sending;
  final VoidCallback onSend;
  final VoidCallback? onImage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 4.h, 8.w, 8.h),
      child: Row(
        children: [
          IconButton(
            tooltip: context.l10n.chatSendPhoto,
            onPressed: onImage,
            icon: Icon(
              Icons.image_outlined,
              color: AppColors.primary,
              size: 24.sp,
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              decoration: InputDecoration(
                hintText: context.l10n.chatMessageHint,
                filled: true,
                fillColor: AppColors.surfaceContainerLowest,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(width: 4.w),
          IconButton(
            tooltip: context.l10n.chatSend,
            onPressed: sending ? null : onSend,
            icon: sending
                ? SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(Icons.send_rounded, color: AppColors.primary, size: 24.sp),
          ),
        ],
      ),
    );
  }
}
