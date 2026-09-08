import 'package:fitlink_user/features/auth/data/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_response_model.g.dart';

@JsonSerializable()
class RegisterResponseModel {
  final String message;
  final RegisterResponseData data;

  RegisterResponseModel({required this.message, required this.data});

  UserModel get user => data.user;
  String get token => data.accessToken;

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$RegisterResponseModelToJson(this);
}

@JsonSerializable()
class RegisterResponseData {
  final UserModel user;
  @JsonKey(name: 'access_token')
  final String accessToken;

  RegisterResponseData({required this.user, required this.accessToken});

  factory RegisterResponseData.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseDataFromJson(json);
  Map<String, dynamic> toJson() => _$RegisterResponseDataToJson(this);
}
