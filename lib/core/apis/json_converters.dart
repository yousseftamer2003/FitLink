double? jsonToDouble(Object? json) {
  if (json == null) return null;
  if (json is num) return json.toDouble();
  if (json is String) return double.tryParse(json);
  return null;
}

int? jsonToInt(Object? json) {
  if (json == null) return null;
  if (json is num) return json.toInt();
  if (json is String) return int.tryParse(json);
  return null;
}

double jsonToDoubleRequired(Object? json) => jsonToDouble(json) ?? 0;

int jsonToIntRequired(Object? json) => jsonToInt(json) ?? 0;
