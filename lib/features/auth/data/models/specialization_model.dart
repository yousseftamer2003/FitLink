import 'package:fitlink_user/features/auth/domain/entities/specialization_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'specialization_model.g.dart';

@JsonSerializable()
class SpecializationModel extends SpecializationEntity {
  SpecializationModel({
    required super.id,
    required super.name,
    @JsonKey(name: 'name_ar') super.nameAr,
    super.slug,
  });

  factory SpecializationModel.fromJson(Map<String, dynamic> json) =>
      _$SpecializationModelFromJson(json);

  Map<String, dynamic> toJson() => _$SpecializationModelToJson(this);
}
