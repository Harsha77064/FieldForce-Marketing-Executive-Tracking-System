import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the login token that the server gives after the face check.
abstract class TokenStore {
  Future<String?> read();
  Future<void> save(String token);
  Future<void> delete();
}

/// Stores the token encrypted on the phone (Android Keystore), so other
/// apps can't read it.
class SecureTokenStore implements TokenStore {
  static const _key = 'access_token';
  final _storage = const FlutterSecureStorage();

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> save(String token) => _storage.write(key: _key, value: token);

  @override
  Future<void> delete() => _storage.delete(key: _key);
}

/// Keeps the token in memory only. Used by tests.
class MemoryTokenStore implements TokenStore {
  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> save(String token) async => this.token = token;

  @override
  Future<void> delete() async => token = null;
}
