// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterResponseModel _$RegisterResponseModelFromJson(
  Map<String, dynamic> json,
) => RegisterResponseModel(
  message: json['message'] as String,
  data: RegisterResponseData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RegisterResponseModelToJson(
  RegisterResponseModel instance,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.data,
};

RegisterResponseData _$RegisterResponseDataFromJson(
  Map<String, dynamic> json,
) => RegisterResponseData(
  user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
  accessToken: json['access_token'] as String,
);

Map<String, dynamic> _$RegisterResponseDataToJson(
  RegisterResponseData instance,
) => <String, dynamic>{
  'user': instance.user,
  'access_token': instance.accessToken,
};
