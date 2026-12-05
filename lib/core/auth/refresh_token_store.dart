import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Onde o refresh token fica entre aberturas do app. Web: em lugar nenhum (cookie HttpOnly).
abstract interface class RefreshTokenStore {
  Future<String?> read();

  Future<void> write(String? token);
}

/// Mobile: Keychain (iOS) e Keystore/EncryptedSharedPreferences (Android).
final class SecureRefreshTokenStore implements RefreshTokenStore {
  SecureRefreshTokenStore([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock_this_device,
            ),
          );

  static const _key = 'tonis.refresh_token';
  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> write(String? token) => token == null
      ? _storage.delete(key: _key)
      : _storage.write(key: _key, value: token);
}

/// Web: o navegador guarda o cookie; o app não toca no token.
final class CookieRefreshTokenStore implements RefreshTokenStore {
  const CookieRefreshTokenStore();

  @override
  Future<String?> read() async => null;

  @override
  Future<void> write(String? token) async {}
}
