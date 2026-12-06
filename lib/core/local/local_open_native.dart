import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

const _keyName = 'tonis_local_db_key_v1';
const _fileName = 'tonis_local.db';
const _storage = FlutterSecureStorage(
  aOptions: AndroidOptions(encryptedSharedPreferences: true),
  iOptions: IOSOptions(
    accessibility: KeychainAccessibility.first_unlock_this_device,
  ),
);

Future<File> _file() async =>
    File(p.join((await getApplicationSupportDirectory()).path, _fileName));

/// Mobile: offline ligado. Em `flutter test` fica desligado (sem Keychain, sem timers de
/// sync); os testes do offline ligam por override de `offlineSupportedProvider`.
bool localOfflineSupported() =>
    !Platform.environment.containsKey('FLUTTER_TEST');

/// Abre o banco local cifrado. A chave (32 bytes aleatórios) fica no Keychain/Keystore e
/// nunca sai do aparelho; sem ela o arquivo é recriado.
Future<QueryExecutor?> openLocalExecutor() async {
  final file = await _file();
  var key = await _storage.read(key: _keyName);
  if (key == null) {
    // Arquivo sem a chave correspondente não se abre: recomeça.
    if (await file.exists()) await file.delete();
    key = newLocalKey();
    await _storage.write(key: _keyName, value: key);
  }
  final hex = key;
  return NativeDatabase.createInBackground(
    file,
    setup: (db) => applyCipher(db, hex),
  );
}

/// Apaga o arquivo e a chave (ex. banco ilegível). O próximo acesso cria outro.
Future<void> destroyLocalDatabase() async {
  final file = await _file();
  if (await file.exists()) await file.delete();
  await _storage.delete(key: _keyName);
}

/// Chave nova em hexadecimal (32 bytes de `Random.secure`).
String newLocalKey() {
  final r = Random.secure();
  return [
    for (var i = 0; i < 32; i++)
      r.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
}

/// Liga a cifra. Falha fechado: sem SQLite3MultipleCiphers (o Dart pode cair no SQLite do
/// sistema se o binário não carregar), o banco não abre em claro.
void applyCipher(Database db, String hexKey) {
  if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(hexKey)) {
    throw StateError('chave do banco local inválida');
  }
  if (db.select('pragma cipher').isEmpty) {
    throw StateError('SQLite sem cifra: banco local desativado');
  }
  db.execute("pragma hexkey = '$hexKey'");
  // Chave errada falha aqui, antes de qualquer dado.
  db.select('select count(*) from sqlite_master');
}
