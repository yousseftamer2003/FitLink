import 'package:fitlink_user/features/subscriptions/domain/entities/subscription_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subscription_models.g.dart';

@JsonSerializable()
class StoreSubscriptionRequestModel {
  StoreSubscriptionRequestModel({
    required this.type,
    this.trainingPlanId,
  });

  final String type;
  @JsonKey(name: 'training_plan_id')
  final String? trainingPlanId;

  Map<String, dynamic> toJson() => _$StoreSubscriptionRequestModelToJson(this);
}

@JsonSerializable()
class AcceptSubscriptionRequestModel {
  AcceptSubscriptionRequestModel({this.startedAt});

  @JsonKey(name: 'started_at')
  final String? startedAt;

  Map<String, dynamic> toJson() =>
      _$AcceptSubscriptionRequestModelToJson(this);
}

@JsonSerializable()
class SubscriptionModel {
  SubscriptionModel({
    required this.id,
    required this.type,
    this.price,
    required this.status,
    this.startedAt,
    this.endsAt,
    required this.coachId,
    required this.clientId,
    this.trainingPlanId,
    this.planAssignmentId,
    this.plan,
    this.coach,
    this.client,
  });

  final String id;
  final String type;
  final String? price;
  final String status;
  @JsonKey(name: 'started_at')
  final String? startedAt;
  @JsonKey(name: 'ends_at')
  final String? endsAt;
  @JsonKey(name: 'coach_id')
  final String coachId;
  @JsonKey(name: 'client_id')
  final String clientId;
  @JsonKey(name: 'training_plan_id')
  final String? trainingPlanId;
  @JsonKey(name: 'plan_assignment_id')
  final String? planAssignmentId;
  final SubscriptionPlanSummaryModel? plan;
  final SubscriptionCoachSummaryModel? coach;
  final SubscriptionClientSummaryModel? client;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  SubscriptionEntity toEntity() {
    return SubscriptionEntity(
      id: id,
      type: _typeFromApi(type),
      status: _statusFromApi(status),
      price: price,
      startedAt: startedAt,
      endsAt: endsAt,
      coachId: coachId,
      clientId: clientId,
      trainingPlanId: trainingPlanId,
      planTitle: plan?.title,
      coachName: coach?.name,
      clientName: client?.fullName,
      clientGoal: client?.goal,
      planAssignmentId: planAssignmentId,
    );
  }
}

@JsonSerializable()
class SubscriptionPlanSummaryModel {
  SubscriptionPlanSummaryModel({required this.id, required this.title});

  final String id;
  final String title;

  factory SubscriptionPlanSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanSummaryModelFromJson(json);
}

@JsonSerializable()
class SubscriptionCoachSummaryModel {
  SubscriptionCoachSummaryModel({required this.id, required this.name});

  final String id;

  /// Nested coach payloads use `full_name`. Some list payloads use `name`.
  @JsonKey(name: 'full_name', readValue: _readCoachName)
  final String name;

  factory SubscriptionCoachSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCoachSummaryModelFromJson(json);
}

Object? _readCoachName(Map<dynamic, dynamic> json, String key) {
  final value = json['full_name'] ?? json['name'];
  if (value == null) return '';
  return value.toString();
}

@JsonSerializable()
class SubscriptionClientSummaryModel {
  SubscriptionClientSummaryModel({
    required this.id,
    @JsonKey(name: 'full_name') required this.fullName,
    this.goal,
  });

  final String id;
  final String fullName;
  final String? goal;

  factory SubscriptionClientSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionClientSummaryModelFromJson(json);
}

SubscriptionType _typeFromApi(String value) {
  return SubscriptionType.values.firstWhere(
    (item) => item.name == value,
    orElse: () => SubscriptionType.monthly,
  );
}

SubscriptionStatus _statusFromApi(String value) {
  return SubscriptionStatus.values.firstWhere(
    (item) => item.name == value,
    orElse: () => SubscriptionStatus.pending,
  );
}
