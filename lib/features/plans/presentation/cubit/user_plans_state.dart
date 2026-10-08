part of 'user_plans_cubit.dart';

@freezed
class UserPlansState with _$UserPlansState {
  const factory UserPlansState.initial() = _UserPlansInitial;
  const factory UserPlansState.loading() = _UserPlansLoading;
  const factory UserPlansState.success({
    required List<PlanAssignmentModel> assigned,
    required List<PlanAssignmentModel> requests,
    required List<SubscriptionEntity> subscriptions,
  }) = _UserPlansSuccess;
  const factory UserPlansState.detail(PlanAssignmentModel plan) =
      _UserPlansDetail;
  const factory UserPlansState.failure(String message) = _UserPlansFailure;
}
