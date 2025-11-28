import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStore {
  static const _keyToken = 'jwt_token';
  final _storage = const FlutterSecureStorage();

  Future<void> saveToken(String token) =>
      _storage.write(key: _keyToken, value: token);
  Future<String?> getToken() => _storage.read(key: _keyToken);
  Future<void> clearToken() => _storage.delete(key: _keyToken);
}
