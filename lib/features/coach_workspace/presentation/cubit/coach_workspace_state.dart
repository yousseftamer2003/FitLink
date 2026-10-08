import 'package:fitlink_user/features/coach_workspace/domain/models/coach_workspace_models.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_workspace_state.freezed.dart';

@freezed
abstract class CoachWorkspaceState with _$CoachWorkspaceState {
  const CoachWorkspaceState._();

  const factory CoachWorkspaceState({
    required CoachWorkspaceProfile profile,
    @Default([]) List<CoachPlan> plans,
    @Default([]) List<CoachPlanRequest> requests,
    @Default([]) List<SubscriptionEntity> subscriptions,
    @Default([]) List<CoachClient> clients,
    @Default(CoachPlanFilter.all) CoachPlanFilter planFilter,
    @Default(CoachRequestFilter.pending) CoachRequestFilter requestFilter,
    @Default('') String clientQuery,
    @Default(false) bool isRefreshing,
    @Default(false) bool isLoading,
    @Default(false) bool accountDeleted,
    String? errorMessage,
  }) = _CoachWorkspaceState;

  List<CoachPlan> get visiblePlans {
    switch (planFilter) {
      case CoachPlanFilter.all:
        return plans;
      case CoachPlanFilter.draft:
        return plans.where((p) => p.status == CoachPlanStatus.draft).toList();
      case CoachPlanFilter.active:
        return plans.where((p) => p.status == CoachPlanStatus.active).toList();
      case CoachPlanFilter.archived:
        return plans.where((p) => p.status == CoachPlanStatus.archived).toList();
    }
  }

  List<CoachPlanRequest> get visibleRequests {
    switch (requestFilter) {
      case CoachRequestFilter.pending:
        return requests
            .where((r) => r.status == CoachAssignmentStatus.pending)
            .toList();
      case CoachRequestFilter.all:
        return requests;
    }
  }

  List<SubscriptionEntity> get visibleSubscriptions {
    switch (requestFilter) {
      case CoachRequestFilter.pending:
        return subscriptions
            .where((item) => item.status == SubscriptionStatus.pending)
            .toList();
      case CoachRequestFilter.all:
        return subscriptions;
    }
  }

  List<SubscriptionEntity> get pendingSubscriptions => subscriptions
      .where((item) => item.status == SubscriptionStatus.pending)
      .toList();

  List<CoachClient> get visibleClients {
    final query = clientQuery.trim().toLowerCase();
    if (query.isEmpty) return clients;
    return clients.where((client) {
      final haystack =
          '${client.name} ${client.goal} ${client.planTitle}'.toLowerCase();
      return haystack.contains(query);
    }).toList();
  }

  int get pendingRequestCount => pendingSubscriptions.length;

  int get activePlanCount =>
      plans.where((p) => p.status == CoachPlanStatus.active).length;

  int get activeClientCount =>
      clients.where((c) => c.status == CoachAssignmentStatus.active).length;

  CoachPlan? planById(String id) {
    for (final plan in plans) {
      if (plan.id == id) return plan;
    }
    return null;
  }

  CoachPlanRequest? requestById(String id) {
    for (final request in requests) {
      if (request.id == id) return request;
    }
    return null;
  }

  SubscriptionEntity? subscriptionById(String id) {
    for (final subscription in subscriptions) {
      if (subscription.id == id) return subscription;
    }
    return null;
  }
}
