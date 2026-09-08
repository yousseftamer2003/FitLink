import 'package:json_annotation/json_annotation.dart';

part 'login_request_body_model.g.dart';

@JsonSerializable(createFactory: false)
class LoginRequestBodyModel {
  @JsonKey(name: 'phone_number')
  final String phone;
  final String password;

  LoginRequestBodyModel({required this.phone, required this.password});

  Map<String, dynamic> toJson() => _$LoginRequestBodyModelToJson(this);
}
