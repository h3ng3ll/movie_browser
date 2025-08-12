import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageDatabase {
  SecureStorageDatabase._();

  static final instance = SecureStorageDatabase._();
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  final String _jwtTokenKey = 'jwtToken1234';

  Future<void> setJwtToken(String token) async {
    return await _secureStorage.write(
      key: _jwtTokenKey,
      value: token,
    );
  }

  Future<void> deleteJwtToken() async {
    return await _secureStorage.delete(
      key: _jwtTokenKey,
    );
  }

  Future<String?> getJwtToken() async {
    return await _secureStorage.read(
      key: _jwtTokenKey,
    );
  }

  Future<void> write(
    String key,
    String value,
  ) async =>
      await _secureStorage.write(
        key: key,
        value: value,
      );

  Future<String?> read(
    String key,
  ) async =>
      await _secureStorage.read(
        key: key,
      );

  Future<void> delete(
    String key,
  ) async =>
      await _secureStorage.delete(
        key: key,
      );
}
