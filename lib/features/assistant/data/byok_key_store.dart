import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Onde fica a chave própria (BYOK). Nunca vai para o servidor nem para logs.
abstract interface class ByokKeyStore {
  Future<String?> read(String memberId);

  Future<void> write(String memberId, String? key);
}

/// Mobile: Keychain/Keystore, só neste aparelho e por pessoa.
final class SecureByokKeyStore implements ByokKeyStore {
  SecureByokKeyStore([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.unlocked_this_device,
            ),
          );

  final FlutterSecureStorage _storage;

  static String _key(String memberId) => 'tonis.ai.byok.anthropic.$memberId';

  @override
  Future<String?> read(String memberId) => _storage.read(key: _key(memberId));

  @override
  Future<void> write(String memberId, String? key) => key == null
      ? _storage.delete(key: _key(memberId))
      : _storage.write(key: _key(memberId), value: key);
}

/// Web (e testes): só em memória; some ao recarregar a página.
final class MemoryByokKeyStore implements ByokKeyStore {
  final _keys = <String, String>{};

  @override
  Future<String?> read(String memberId) async => _keys[memberId];

  @override
  Future<void> write(String memberId, String? key) async {
    if (key == null) {
      _keys.remove(memberId);
    } else {
      _keys[memberId] = key;
    }
  }
}
