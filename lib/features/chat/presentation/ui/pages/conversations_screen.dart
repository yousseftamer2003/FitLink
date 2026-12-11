import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/app_image.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/features/chat/domain/entities/chat_entities.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:fitlink_user/features/chat/presentation/cubit/conversations_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(context.l10n.commonMessages, style: Styles.titleLg),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: BlocBuilder<ConversationsCubit, ConversationsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const AsyncLoadingView(),
            loading: () => const AsyncLoadingView(),
            failure: (message, code) => AsyncErrorView(
              message: code?.resolve(context.l10n) ?? message,
              onRetry: () => context.read<ConversationsCubit>().load(),
            ),
            success: (currentUserId, conversations) {
              if (conversations.isEmpty) {
                return AsyncEmptyView(message: context.l10n.convEmpty);
              }
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () => context.read<ConversationsCubit>().load(),
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                  itemCount: conversations.length,
                  separatorBuilder: (_, _) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    final conversation = conversations[index];
                    return _ConversationTile(
                      conversation: conversation,
                      currentUserId: currentUserId,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({
    required this.conversation,
    required this.currentUserId,
  });

  final ConversationEntity conversation;
  final String currentUserId;

  @override
  Widget build(BuildContext context) {
    final peer = conversation.peerOf(currentUserId);
    final preview = conversation.latestMessage?.preview ??
        context.l10n.convNoMessages;
    final unread = conversation.unreadCount;

    return Material(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: () async {
          await context.pushNamed(
            Routes.chatThread,
            arguments: ChatThreadArgs(
              conversationId: conversation.id,
              peerName: peer.fullName,
            ),
          );
          if (!context.mounted) return;
          context.read<ConversationsCubit>().load();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          child: Row(
            children: [
              _Avatar(name: peer.fullName, photoUrl: peer.profilePhotoUrl),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            peer.fullName.isEmpty ? context.l10n.convChat : peer.fullName,
                            style: Styles.titleLg.copyWith(fontSize: 16.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (conversation.isPinned)
                          Icon(
                            Icons.push_pin_rounded,
                            size: 16.sp,
                            color: AppColors.primary,
                          ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      preview,
                      style: Styles.bodyMd,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Column(
                children: [
                  if (unread > 0)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        unread > 99 ? '99+' : '$unread',
                        style: Styles.labelSm.copyWith(color: AppColors.onPrimary),
                      ),
                    ),
                  IconButton(
                    tooltip: conversation.isPinned
            ? context.l10n.convUnpin
            : context.l10n.convPin,
                    onPressed: () async {
                      final error = await context
                          .read<ConversationsCubit>()
                          .togglePin(conversation);
                      if (!context.mounted || error == null) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(error),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    icon: Icon(
                      conversation.isPinned
                          ? Icons.push_pin_rounded
                          : Icons.push_pin_outlined,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, this.photoUrl});

  final String name;
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    final url = photoUrl;
    return CircleAvatar(
      radius: 24.r,
      backgroundColor: AppColors.surfaceContainerHigh,
      child: url != null && url.isNotEmpty
          ? ClipOval(
              child: AppImage(url, width: 48.r, height: 48.r),
            )
          : Text(
              name.isEmpty ? '?' : name.characters.first.toUpperCase(),
              style: Styles.titleLg.copyWith(color: AppColors.primary),
            ),
    );
  }
}
