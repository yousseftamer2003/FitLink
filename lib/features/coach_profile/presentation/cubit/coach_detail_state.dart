part of 'coach_detail_cubit.dart';

@freezed
class CoachDetailState with _$CoachDetailState {
  const factory CoachDetailState.initial() = _CoachDetailInitial;
  const factory CoachDetailState.loading() = _CoachDetailLoading;
  const factory CoachDetailState.success({
    required CoachProfileModel profile,
    required PublicCoachModel raw,
    required List<TrainingPlanModel> plans,
    @Default(false) bool isSubmitting,
    String? actionMessage,
    AppMessage? actionCode,
  }) = _CoachDetailSuccess;
  const factory CoachDetailState.failure(String message) = _CoachDetailFailure;
}
