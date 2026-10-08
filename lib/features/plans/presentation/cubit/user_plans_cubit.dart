import 'package:bloc/bloc.dart';
import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/plans/data/models/plan_models.dart';
import 'package:fitlink_user/features/plans/domain/repositories/plans_repository.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:fitlink_user/features/subscriptions/domain/repositories/subscriptions_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_plans_state.dart';
part 'user_plans_cubit.freezed.dart';

class UserPlansCubit extends Cubit<UserPlansState> {
  UserPlansCubit({
    required UserPlansRepository userPlansRepository,
    required SubscriptionsRepository subscriptionsRepository,
  })  : _repository = userPlansRepository,
        _subscriptionsRepository = subscriptionsRepository,
        super(const UserPlansState.initial());

  final UserPlansRepository _repository;
  final SubscriptionsRepository _subscriptionsRepository;

  Future<void> load() async {
    emit(const UserPlansState.loading());
    final assigned = await _repository.listAssignedPlans();
    final requests = await _repository.listPlanRequests();
    final subscriptions = await _subscriptionsRepository.listUserSubscriptions();

    assigned.when(
      success: (plans) {
        requests.when(
          success: (pending) {
            subscriptions.when(
              success: (items) => emit(
                UserPlansState.success(
                  assigned: plans,
                  requests: pending,
                  subscriptions: items,
                ),
              ),
              failure: (error) => emit(UserPlansState.failure(error.message)),
            );
          },
          failure: (error) => emit(UserPlansState.failure(error.message)),
        );
      },
      failure: (error) => emit(UserPlansState.failure(error.message)),
    );
  }

  Future<void> loadDetail(String planId) async {
    emit(const UserPlansState.loading());
    final result = await _repository.getAssignedPlan(planId);
    result.when(
      success: (plan) => emit(UserPlansState.detail(plan)),
      failure: (error) => emit(UserPlansState.failure(error.message)),
    );
  }

  List<SubscriptionEntity> activeSubscriptions(List<SubscriptionEntity> all) {
    return all
        .where((item) => item.status == SubscriptionStatus.active)
        .toList();
  }

  List<SubscriptionEntity> pendingSubscriptions(List<SubscriptionEntity> all) {
    return all
        .where((item) => item.status == SubscriptionStatus.pending)
        .toList();
  }

  List<SubscriptionEntity> inactiveSubscriptions(
    List<SubscriptionEntity> all,
  ) {
    return all
        .where(
          (item) =>
              item.status == SubscriptionStatus.rejected ||
              item.status == SubscriptionStatus.cancelled,
        )
        .toList();
  }
}
