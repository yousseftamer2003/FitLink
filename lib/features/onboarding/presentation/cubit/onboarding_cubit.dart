import 'package:fitlink_user/core/helpers/local_storage_helper.dart';
import 'package:fitlink_user/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({int totalPages = 3}) : super(OnboardingState(totalPages: totalPages));

  void onPageChanged(int page) {
    emit(state.copyWith(currentPage: page));
  }

  Future<void> completeOnboarding() async {
    await LocalStorageHelper.setOnboardingCompleted();
    emit(state.copyWith(isCompleted: true));
  }
}
