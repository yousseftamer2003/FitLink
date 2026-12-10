import 'package:fitlink_user/core/helpers/extensions.dart';
import 'package:fitlink_user/core/router/routes.dart';
import 'package:fitlink_user/core/theme/app_colors.dart';
import 'package:fitlink_user/core/theme/styles.dart';
import 'package:fitlink_user/core/widgets/onboarding_page_indicator.dart';
import 'package:fitlink_user/core/widgets/primary_button.dart';
import 'package:fitlink_user/features/onboarding/domain/onboarding_page_data.dart';
import 'package:fitlink_user/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:fitlink_user/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:fitlink_user/features/onboarding/presentation/widgets/onboarding_feature_card.dart';
import 'package:fitlink_user/features/onboarding/presentation/widgets/onboarding_hero_visual.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext(int currentPage, int pageCount) {
    if (currentPage < pageCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
      return;
    }
    context.read<OnboardingCubit>().completeOnboarding();
  }

  void _onSkip() {
    context.read<OnboardingCubit>().completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final pages = onboardingPages(context.l10n);

    return BlocListener<OnboardingCubit, OnboardingState>(
      listenWhen: (prev, curr) => prev.isCompleted != curr.isCompleted,
      listener: (context, state) {
        if (state.isCompleted) {
          context.pushReplacementNamed(Routes.roleSelection);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _OnboardingHeader(onSkip: _onSkip),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: context.read<OnboardingCubit>().onPageChanged,
                  itemBuilder: (context, index) {
                    return _OnboardingPageContent(
                      page: pages[index],
                      pageIndex: index,
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                child: BlocBuilder<OnboardingCubit, OnboardingState>(
                  builder: (context, state) {
                    final isLastPage =
                        state.currentPage == pages.length - 1;
                    return Column(
                      children: [
                        OnboardingPageIndicator(
                          controller: _pageController,
                          count: pages.length,
                        ),
                        SizedBox(height: 24.h),
                        PrimaryButton(
                          label: isLastPage
                              ? context.l10n.onboardingGetStarted
                              : context.l10n.onboardingNext,
                          icon: isLastPage
                              ? null
                              : Icons.arrow_forward_rounded,
                          onPressed: () =>
                              _onNext(state.currentPage, pages.length),
                          backgroundColor: AppColors.primary,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader({required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 12.w, 0),
      child: Row(
        children: [
          Text('FitLink', style: Styles.brandLabel),
          const Spacer(),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              minimumSize: Size(48.w, 48.h),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(context.l10n.onboardingSkip, style: Styles.skipLabel),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPageContent extends StatelessWidget {
  const _OnboardingPageContent({required this.page, required this.pageIndex});

  final OnboardingPageData page;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    final isFeaturePage = page.features.isNotEmpty;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        children: [
          SizedBox(height: isFeaturePage ? 4.h : 12.h),
          OnboardingHeroVisual(page: page, pageIndex: pageIndex),
          SizedBox(height: isFeaturePage ? 16.h : 32.h),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: Styles.onboardingTitle,
          ),
          SizedBox(height: isFeaturePage ? 8.h : 12.h),
          Text(
            page.subtitle,
            textAlign: TextAlign.center,
            style: Styles.onboardingSubtitle,
          ),
          if (isFeaturePage) ...[
            SizedBox(height: 16.h),
            ...page.features.asMap().entries.map(
              (entry) => Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: OnboardingFeatureCard(
                  icon: entry.value.icon,
                  title: entry.value.title,
                  subtitle: entry.value.subtitle,
                  color: entry.value.color,
                  delay: entry.key * 80,
                ),
              ),
            ),
          ],
          SizedBox(height: isFeaturePage ? 8.h : 24.h),
        ],
      ),
    );
  }
}
