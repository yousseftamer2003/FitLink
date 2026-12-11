import 'package:json_annotation/json_annotation.dart';

part 'google_login_request_body_model.g.dart';

@JsonSerializable()
class GoogleLoginRequestBodyModel {
  GoogleLoginRequestBodyModel({required this.idToken});

  @JsonKey(name: 'id_token')
  final String idToken;

  factory GoogleLoginRequestBodyModel.fromJson(Map<String, dynamic> json) =>
      _$GoogleLoginRequestBodyModelFromJson(json);

  Map<String, dynamic> toJson() => _$GoogleLoginRequestBodyModelToJson(this);
}
