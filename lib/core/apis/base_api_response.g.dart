// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseApiResponseMap _$BaseApiResponseMapFromJson(Map<String, dynamic> json) =>
    BaseApiResponseMap(
      message: json['message'] as String?,
      data: _mapFromJson(json['data']),
    );

Map<String, dynamic> _$BaseApiResponseMapToJson(BaseApiResponseMap instance) =>
    <String, dynamic>{'message': instance.message, 'data': instance.data};

BaseApiResponseList<T> _$BaseApiResponseListFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => BaseApiResponseList<T>(
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>).map(fromJsonT).toList(),
);

Map<String, dynamic> _$BaseApiResponseListToJson<T>(
  BaseApiResponseList<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'message': instance.message,
  'data': instance.data.map(toJsonT).toList(),
};
