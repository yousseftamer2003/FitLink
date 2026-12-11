import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/coach_profile/domain/models/coach_profile_model.dart';
import 'package:fitlink_user/features/marketplace/data/mappers/public_coach_mapper.dart';
import 'package:fitlink_user/features/marketplace/data/models/marketplace_models.dart';
import 'package:fitlink_user/features/marketplace/domain/repositories/marketplace_repository.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/subscriptions/domain/repositories/subscriptions_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fitlink_user/core/localization/labels.dart';

part 'coach_detail_state.dart';
part 'coach_detail_cubit.freezed.dart';

class CoachDetailCubit extends Cubit<CoachDetailState> {
  CoachDetailCubit({
    required MarketplaceRepository marketplaceRepository,
    required SubscriptionsRepository subscriptionsRepository,
  })  : _marketplaceRepository = marketplaceRepository,
        _subscriptionsRepository = subscriptionsRepository,
        super(const CoachDetailState.initial());

  final MarketplaceRepository _marketplaceRepository;
  final SubscriptionsRepository _subscriptionsRepository;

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
      success: (profile, raw, plans, isSubmitting, actionMessage, actionCode) async {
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
              actionCode: AppMessage.coachRatingSaved,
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

  Future<void> subscribeMonthly() async {
    await _requestSubscription(
      type: SubscriptionType.monthly,
      successCode: AppMessage.coachMonthlyRequested,
    );
  }

  Future<void> subscribeToPlan(String planId) async {
    await _requestSubscription(
      type: SubscriptionType.plan,
      trainingPlanId: planId,
      successCode: AppMessage.coachPlanRequested,
    );
  }

  Future<void> _requestSubscription({
    required SubscriptionType type,
    String? trainingPlanId,
    required AppMessage successCode,
  }) async {
    await state.maybeWhen(
      success: (profile, raw, plans, isSubmitting, actionMessage, actionCode) async {
        emit(
          CoachDetailState.success(
            profile: profile,
            raw: raw,
            plans: plans,
            isSubmitting: true,
          ),
        );
        final result = await _subscriptionsRepository.requestCoachSubscription(
          coachId: raw.id,
          type: type,
          trainingPlanId: trainingPlanId,
        );
        result.when(
          success: (_) async {
            await _refreshCoach(raw.id, successCode: successCode);
          },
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

  Future<void> _refreshCoach(
    String coachId, {
    required AppMessage successCode,
  }) async {
    final result = await _marketplaceRepository.getCoach(coachId);
    result.when(
      success: (data) => emit(
        CoachDetailState.success(
          profile: data.raw.toProfileModel(),
          raw: data.raw,
          plans: data.plans,
          actionCode: successCode,
        ),
      ),
      failure: (_) {},
    );
  }
}
