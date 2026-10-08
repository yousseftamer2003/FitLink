import 'package:fitlink_user/core/apis/api_result.dart';
import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';

abstract class SubscriptionsRepository {
  Future<ApiResult<List<SubscriptionEntity>>> listUserSubscriptions();

  Future<ApiResult<SubscriptionEntity>> requestCoachSubscription({
    required String coachId,
    required SubscriptionType type,
    String? trainingPlanId,
  });

  Future<ApiResult<List<SubscriptionEntity>>> listCoachSubscriptions();

  Future<ApiResult<SubscriptionEntity>> acceptCoachSubscription({
    required String subscriptionId,
    String? startedAt,
  });

  Future<ApiResult<SubscriptionEntity>> rejectCoachSubscription(
    String subscriptionId,
  );
}
