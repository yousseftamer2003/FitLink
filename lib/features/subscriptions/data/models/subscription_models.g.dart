// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreSubscriptionRequestModel _$StoreSubscriptionRequestModelFromJson(
  Map<String, dynamic> json,
) => StoreSubscriptionRequestModel(
  type: json['type'] as String,
  trainingPlanId: json['training_plan_id'] as String?,
);

Map<String, dynamic> _$StoreSubscriptionRequestModelToJson(
  StoreSubscriptionRequestModel instance,
) => <String, dynamic>{
  'type': instance.type,
  'training_plan_id': instance.trainingPlanId,
};

AcceptSubscriptionRequestModel _$AcceptSubscriptionRequestModelFromJson(
  Map<String, dynamic> json,
) => AcceptSubscriptionRequestModel(startedAt: json['started_at'] as String?);

Map<String, dynamic> _$AcceptSubscriptionRequestModelToJson(
  AcceptSubscriptionRequestModel instance,
) => <String, dynamic>{'started_at': instance.startedAt};

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    SubscriptionModel(
      id: json['id'] as String,
      type: json['type'] as String,
      price: json['price'] as String?,
      status: json['status'] as String,
      startedAt: json['started_at'] as String?,
      endsAt: json['ends_at'] as String?,
      coachId: json['coach_id'] as String,
      clientId: json['client_id'] as String,
      trainingPlanId: json['training_plan_id'] as String?,
      planAssignmentId: json['plan_assignment_id'] as String?,
      plan: json['plan'] == null
          ? null
          : SubscriptionPlanSummaryModel.fromJson(
              json['plan'] as Map<String, dynamic>,
            ),
      coach: json['coach'] == null
          ? null
          : SubscriptionCoachSummaryModel.fromJson(
              json['coach'] as Map<String, dynamic>,
            ),
      client: json['client'] == null
          ? null
          : SubscriptionClientSummaryModel.fromJson(
              json['client'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SubscriptionModelToJson(SubscriptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'price': instance.price,
      'status': instance.status,
      'started_at': instance.startedAt,
      'ends_at': instance.endsAt,
      'coach_id': instance.coachId,
      'client_id': instance.clientId,
      'training_plan_id': instance.trainingPlanId,
      'plan_assignment_id': instance.planAssignmentId,
      'plan': instance.plan,
      'coach': instance.coach,
      'client': instance.client,
    };

SubscriptionPlanSummaryModel _$SubscriptionPlanSummaryModelFromJson(
  Map<String, dynamic> json,
) => SubscriptionPlanSummaryModel(
  id: json['id'] as String,
  title: json['title'] as String,
);

Map<String, dynamic> _$SubscriptionPlanSummaryModelToJson(
  SubscriptionPlanSummaryModel instance,
) => <String, dynamic>{'id': instance.id, 'title': instance.title};

SubscriptionCoachSummaryModel _$SubscriptionCoachSummaryModelFromJson(
  Map<String, dynamic> json,
) => SubscriptionCoachSummaryModel(
  id: json['id'] as String,
  name: _readCoachName(json, 'full_name') as String,
);

Map<String, dynamic> _$SubscriptionCoachSummaryModelToJson(
  SubscriptionCoachSummaryModel instance,
) => <String, dynamic>{'id': instance.id, 'full_name': instance.name};

SubscriptionClientSummaryModel _$SubscriptionClientSummaryModelFromJson(
  Map<String, dynamic> json,
) => SubscriptionClientSummaryModel(
  id: json['id'] as String,
  fullName: json['full_name'] as String,
  goal: json['goal'] as String?,
);

Map<String, dynamic> _$SubscriptionClientSummaryModelToJson(
  SubscriptionClientSummaryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'goal': instance.goal,
};
