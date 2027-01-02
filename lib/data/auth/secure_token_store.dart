import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persistent, secure token storage.
abstract class SecureTokenStore {
  Future<String?> read();
  Future<void> write(String token);
  Future<void> clear();
}

class FlutterSecureTokenStore implements SecureTokenStore {
  FlutterSecureTokenStore([FlutterSecureStorage? storage])
      : _storage = storage ??
            const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  static const _key = 'auth_bearer_token';

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> write(String token) => _storage.write(key: _key, value: token);

  @override
  Future<void> clear() => _storage.delete(key: _key);
}

/// In-memory implementation for tests and non-persistent session previews.
class InMemorySecureTokenStore implements SecureTokenStore {
  String? _token;

  @override
  Future<String?> read() async => _token;

  @override
  Future<void> write(String token) async => _token = token;

  @override
  Future<void> clear() async => _token = null;
}
