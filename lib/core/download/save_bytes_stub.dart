import 'dart:typed_data';

const bool canSaveBytes = false;

void saveBytes(
  Uint8List bytes, {
  required String filename,
  required String mimeType,
}) => throw UnsupportedError('Download indisponível nesta plataforma');
