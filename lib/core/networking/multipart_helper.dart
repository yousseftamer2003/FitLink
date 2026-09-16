import 'package:dio/dio.dart';

class MultipartHelper {
  MultipartHelper._();

  static Future<MultipartFile> fromPath(String path) {
    final filename = path.split(RegExp(r'[/\\]')).last;
    return MultipartFile.fromFile(path, filename: filename);
  }

  static Map<String, dynamic> withoutNulls(Map<String, dynamic> source) {
    final map = <String, dynamic>{};
    source.forEach((key, value) {
      if (value != null) {
        map[key] = value;
      }
    });
    return map;
  }

  static FormData fromMap(Map<String, dynamic> source) {
    return FormData.fromMap(withoutNulls(source));
  }

  static const String methodOverridePut = 'PUT';
}
