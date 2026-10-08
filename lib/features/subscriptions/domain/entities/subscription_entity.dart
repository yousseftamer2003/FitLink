enum SubscriptionType { monthly, plan }

enum SubscriptionStatus { pending, active, rejected, cancelled }

class SubscriptionEntity {
  const SubscriptionEntity({
    required this.id,
    required this.type,
    required this.status,
    this.price,
    this.startedAt,
    this.endsAt,
    required this.coachId,
    required this.clientId,
    this.trainingPlanId,
    this.planTitle,
    this.coachName,
    this.clientName,
    this.clientGoal,
    this.planAssignmentId,
  });

  final String id;
  final SubscriptionType type;
  final SubscriptionStatus status;
  final String? price;
  final String? startedAt;
  final String? endsAt;
  final String coachId;
  final String clientId;
  final String? trainingPlanId;
  final String? planTitle;
  final String? coachName;
  final String? clientName;
  final String? clientGoal;
  final String? planAssignmentId;

  String get displayTitle {
    if (type == SubscriptionType.monthly) {
      return 'Monthly online coaching';
    }
    return planTitle ?? 'Training plan';
  }

  String get priceLabel {
    final value = double.tryParse(price ?? '');
    if (value == null) return price ?? '—';
    return '\$${value.toStringAsFixed(0)}';
  }
}
