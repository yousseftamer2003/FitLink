import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/band_header.dart';
import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_cubit.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/cubit/coach_workspace_state.dart';
import 'package:fitlink_user/features/coach_workspace/presentation/widgets/coach_workspace_widgets.dart';
import 'package:fitlink_user/features/home/presentation/widgets/home_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CoachClientsScreen extends StatelessWidget {
  const CoachClientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<CoachWorkspaceCubit, CoachWorkspaceState>(
          builder: (context, state) {
            final isLoadingClients = state.clients.isEmpty &&
                (state.isLoading || state.isRefreshing);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BandHeader(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(8.w, 8.h, 16.w, 8.h),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: context.pop,
                              color: AppColors.onBand,
                              icon: const Icon(Icons.arrow_back_rounded),
                            ),
                            Expanded(
                              child: Text(
                                context.l10n.chClients,
                                style: Styles.headlineMd.copyWith(
                                  color: AppColors.onBand,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          context.l10n.ccSubtitle,
                          style: Styles.bodyMd.copyWith(
                            color: AppColors.onBandMuted,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: HomeSearchBar(
                          hint: context.l10n.ccSearchHint,
                          onTap: () => _openSearch(context, state.clientQuery),
                          onBand: true,
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.clientQuery.isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      context.l10n.ccShowingResults(state.clientQuery),
                      style: Styles.labelSm,
                    ),
                  ),
                ],
                SizedBox(height: 16.h),
                Expanded(
                  child: isLoadingClients
                      ? const _ClientsSkeleton()
                      : state.visibleClients.isEmpty
                      ? ListView(
                          children: [
                            CoachEmptyState(
                              icon: Icons.groups_outlined,
                              title: context.l10n.ccNoClients,
                              message: context.l10n.ccNoClientsBody,
                            ),
                          ],
                        )
                      : ListView.separated(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                          itemCount: state.visibleClients.length,
                          separatorBuilder: (_, _) => SizedBox(height: 12.h),
                          itemBuilder: (context, index) {
                            return CoachClientCard(
                              client: state.visibleClients[index],
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _openSearch(BuildContext context, String current) async {
    final cubit = context.read<CoachWorkspaceCubit>();
    final controller = TextEditingController(text: current);
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16.w,
            16.h,
            16.w,
            16.h + MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.ccSearchTitle, style: Styles.titleLg),
              SizedBox(height: 12.h),
              TextField(
                controller: controller,
                autofocus: true,
                textInputAction: TextInputAction.search,
                style: Styles.bodyMd.copyWith(color: AppColors.onSurface),
                decoration: InputDecoration(
                  hintText: context.l10n.ccSearchFieldHint,
                  filled: true,
                  fillColor: AppColors.surfaceContainerLow,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (value) => Navigator.pop(sheetContext, value),
              ),
              SizedBox(height: 12.h),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(sheetContext, controller.text),
                  child: Text(
                    context.l10n.ccSearch,
                    style: Styles.sectionAction,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
    cubit.setClientQuery(result ?? current);
  }
}

class _ClientsSkeleton extends StatelessWidget {
  const _ClientsSkeleton();

  static const _placeholder = CoachClient(
    id: 'loading',
    name: '',
    planTitle: '',
    goal: '',
    currentDay: 4,
    durationDays: 30,
    status: CoachAssignmentStatus.active,
  );

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
        itemCount: 4,
        separatorBuilder: (_, _) => SizedBox(height: 12.h),
        itemBuilder: (_, _) => const CoachClientCard(client: _placeholder),
      ),
    );
  }
}
