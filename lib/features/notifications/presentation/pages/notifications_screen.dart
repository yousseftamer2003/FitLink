import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/async_state_views.dart';
import 'package:fitlink_user/core/widgets/band_header.dart';
import 'package:fitlink_user/core/widgets/rtl_mirror.dart';
import 'package:fitlink_user/features/auth/presentation/constants/auth_assets.dart';
import 'package:fitlink_user/features/auth/presentation/ui/widgets/auth_icon.dart';
import 'package:fitlink_user/features/chat/presentation/chat_thread_args.dart';
import 'package:fitlink_user/features/notifications/domain/models/app_notification.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitlink_user/features/notifications/presentation/cubit/notifications_state.dart';
import 'package:fitlink_user/features/notifications/presentation/widgets/notification_filter_chips.dart';
import 'package:fitlink_user/features/notifications/presentation/widgets/notification_tile.dart';
import 'package:fitlink_user/features/notifications/presentation/widgets/notifications_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// The bell screen: every notification the backend stored for this account,
/// newest first, with the unread state and a read action on tap.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    // Opening the screen always asks the server again, so a notification that
    // arrived while the app was closed shows up without a manual pull.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<NotificationsCubit>().load(silent: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            final cubit = context.read<NotificationsCubit>();
            return Column(
              children: [
                BandHeader(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _NotificationsHeader(
                        unreadCount: state.unreadCount,
                        onMarkAllRead: state.hasUnread && !state.isMarkingAllRead
                            ? cubit.markAllAsRead
                            : null,
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                        child: Text(
                          state.hasUnread
                              ? context.l10n.ntUnreadUpdates(state.unreadCount)
                              : context.l10n.ntSubtitle,
                          style: Styles.bodyMd.copyWith(
                            color: AppColors.onBandMuted,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: NotificationFilterChips(
                          selected: state.filter,
                          onSelected: cubit.setFilter,
                          onBand: true,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: cubit.refresh,
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                        if (state.isLoading)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: AsyncLoadingView(),
                          )
                        else if (state.errorMessage != null &&
                            state.items.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: AsyncErrorView(
                              message: state.errorMessage!,
                              onRetry: () => cubit.load(),
                            ),
                          )
                        else if (state.visibleItems.isEmpty)
                          SliverToBoxAdapter(
                            child: NotificationsEmptyState(
                              message: _emptyCopy(context, state.filter),
                              actionLabel:
                                  state.filter == NotificationFilter.all
                                  ? context.l10n.ntFindCoach
                                  : null,
                              onAction: state.filter == NotificationFilter.all
                                  ? () => context.pushNamed(Routes.search)
                                  : null,
                            ),
                          )
                        else ...[
                          if (state.todayItems.isNotEmpty)
                            ..._section(
                              context,
                              title: context.l10n.ntToday,
                              items: state.todayItems,
                            ),
                          if (state.earlierItems.isNotEmpty)
                            ..._section(
                              context,
                              title: context.l10n.ntEarlier,
                              items: state.earlierItems,
                            ),
                          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _section(
    BuildContext context, {
    required String title,
    required List<AppNotification> items,
  }) {
    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24.w, 0, 16.w, 12.h),
          child: Text(title, style: Styles.notificationsSectionLabel),
        ),
      ),
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        sliver: SliverList.separated(
          itemCount: items.length,
          separatorBuilder: (_, _) => SizedBox(height: 12.h),
          itemBuilder: (context, index) {
            final item = items[index];
            return NotificationTile(
              notification: item,
              onTap: () => _onNotificationTap(context, item),
            );
          },
        ),
      ),
      SliverToBoxAdapter(child: SizedBox(height: 24.h)),
    ];
  }

  void _onNotificationTap(BuildContext context, AppNotification item) {
    context.read<NotificationsCubit>().markAsRead(item.id);

    if (item.type == NotificationType.message) {
      context.pushNamed(
        Routes.chatThread,
        arguments: ChatThreadArgs(conversationId: item.conversationId),
      );
    }
  }

  String _emptyCopy(BuildContext context, NotificationFilter filter) {
    return switch (filter) {
      NotificationFilter.all => context.l10n.ntEmptyAll,
      NotificationFilter.message => context.l10n.ntEmptyMessages,
      NotificationFilter.reminder => context.l10n.ntEmptyReminders,
      NotificationFilter.announcement => context.l10n.ntEmptyAnnouncements,
    };
  }
}

class _NotificationsHeader extends StatelessWidget {
  const _NotificationsHeader({
    required this.unreadCount,
    this.onMarkAllRead,
  });

  final int unreadCount;
  final VoidCallback? onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            tooltip: context.l10n.commonBack,
            icon: RtlMirror(
              child: AuthIcon(
                assetPath: AuthAssets.back,
                width: 16.w,
                height: 16.w,
                color: AppColors.onBand,
              ),
            ),
          ),
          Expanded(
            child: Text(
              context.l10n.commonNotifications,
              style: Styles.brandLabel.copyWith(color: AppColors.onBand),
            ),
          ),
          if (onMarkAllRead != null)
            TextButton(
              onPressed: onMarkAllRead,
              style: TextButton.styleFrom(
                minimumSize: Size(48.w, 48.h),
                padding: EdgeInsets.symmetric(horizontal: 8.w),
              ),
              child: Text(
                unreadCount > 1
                    ? context.l10n.ntMarkAllRead
                    : context.l10n.ntMarkAsRead,
                style: Styles.sectionAction.copyWith(
                  color: AppColors.accentMint,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
