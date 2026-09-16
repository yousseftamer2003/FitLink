import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/coach_profile_model.dart';
import 'package:fitlink_user/features/marketplace/data/mappers/public_coach_mapper.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_detail_state.dart';
part 'coach_detail_cubit.freezed.dart';

class CoachDetailCubit extends Cubit<CoachDetailState> {
  CoachDetailCubit({
    required MarketplaceRepository marketplaceRepository,
    required UserPlansRepository userPlansRepository,
  })  : _marketplaceRepository = marketplaceRepository,
        _userPlansRepository = userPlansRepository,
        super(const CoachDetailState.initial());

  final MarketplaceRepository _marketplaceRepository;
  final UserPlansRepository _userPlansRepository;

  Future<void> load(String coachId) async {
    emit(const CoachDetailState.loading());
    final result = await _marketplaceRepository.getCoach(coachId);
    result.when(
      success: (data) => emit(
        CoachDetailState.success(
          profile: data.raw.toProfileModel(),
          raw: data.raw,
          plans: data.plans,
        ),
      ),
      failure: (error) => emit(CoachDetailState.failure(error.message)),
    );
  }

  Future<void> rate({required int rating, String? comment}) async {
    await state.maybeWhen(
      success: (profile, raw, plans, isSubmitting, actionMessage) async {
        emit(
          CoachDetailState.success(
            profile: profile,
            raw: raw,
            plans: plans,
            isSubmitting: true,
          ),
        );
        final result = await _marketplaceRepository.rateCoach(
          coachId: raw.id,
          rating: rating,
          comment: comment,
        );
        result.when(
          success: (data) => emit(
            CoachDetailState.success(
              profile: data.raw.toProfileModel(),
              raw: data.raw,
              plans: data.plans,
              actionMessage: 'Rating saved.',
            ),
          ),
          failure: (error) => emit(
            CoachDetailState.success(
              profile: profile,
              raw: raw,
              plans: plans,
              actionMessage: error.message,
            ),
          ),
        );
      },
      orElse: () async {},
    );
  }

  Future<void> requestPlan(String planId) async {
    await state.maybeWhen(
      success: (profile, raw, plans, isSubmitting, actionMessage) async {
        emit(
          CoachDetailState.success(
            profile: profile,
            raw: raw,
            plans: plans,
            isSubmitting: true,
          ),
        );
        final result = await _userPlansRepository.requestPlan(planId);
        result.when(
          success: (_) => emit(
            CoachDetailState.success(
              profile: profile,
              raw: raw,
              plans: plans,
              actionMessage: 'Plan requested. Track it in My Plans.',
            ),
          ),
          failure: (error) => emit(
            CoachDetailState.success(
              profile: profile,
              raw: raw,
              plans: plans,
              actionMessage: error.message,
            ),
          ),
        );
      },
      orElse: () async {},
    );
  }
}
