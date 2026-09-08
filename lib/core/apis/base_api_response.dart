import 'package:json_annotation/json_annotation.dart';

part 'base_api_response.g.dart';

@JsonSerializable()
class BaseApiResponseMap {
  final String? message;
  @JsonKey(fromJson: _mapFromJson)
  final Map<String, dynamic> data;

  BaseApiResponseMap({this.message, required this.data});

  factory BaseApiResponseMap.fromJson(Map<String, dynamic> json) =>
      _$BaseApiResponseMapFromJson(json);
}

Map<String, dynamic> _mapFromJson(Object? json) {
  if (json is Map<String, dynamic>) return json;
  if (json is Map) return Map<String, dynamic>.from(json);
  return <String, dynamic>{};
}

@JsonSerializable(genericArgumentFactories: true)
class BaseApiResponseList<T> {
  final String? message;
  final List<T> data;

  BaseApiResponseList({required this.message, required this.data});

  factory BaseApiResponseList.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$BaseApiResponseListFromJson(json, fromJsonT);
}