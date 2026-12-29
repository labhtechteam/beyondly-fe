import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenManager {
  static const _key = 'beyondly_access_token';
  static const _storage = FlutterSecureStorage();

  /// The router listens to this, so sign in / sign out redirects automatically.
  static final token = ValueNotifier<String?>(null);

  static Future<void> load() async => token.value = await _storage.read(key: _key);

  static Future<void> save(String value) async {
    await _storage.write(key: _key, value: value);
    token.value = value;
  }

  static Future<void> clear() async {
    await _storage.delete(key: _key);
    token.value = null;
  }
}
