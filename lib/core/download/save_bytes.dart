import 'dart:typed_data';

import 'save_bytes_stub.dart'
    if (dart.library.js_interop) 'save_bytes_web.dart'
    as impl;

/// O download de arquivos existe nesta plataforma? (Hoje só no web.)
bool get canSaveBytes => impl.canSaveBytes;

/// Oferece os bytes para download com o nome dado (web: arquivo baixado pelo navegador).
void saveBytes(
  Uint8List bytes, {
  required String filename,
  required String mimeType,
}) => impl.saveBytes(bytes, filename: filename, mimeType: mimeType);
