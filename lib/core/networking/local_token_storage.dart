import 'package:fitlink_user/core/helpers/local_storage_helper.dart';

abstract class TokenStorage {
  Future<void> saveToken(String token);
  Future<void> clearToken();
}

abstract class TokenProvider {
  Future<String?> getToken();
}

class LocalTokenStorage implements TokenStorage, TokenProvider {
  @override
  Future<void> saveToken(String token) {
    return LocalStorageHelper.saveToken(token);
  }

  @override
  Future<void> clearToken() {
    return LocalStorageHelper.clearToken();
  }

  @override
  Future<String?> getToken() async => LocalStorageHelper.getToken();
}
