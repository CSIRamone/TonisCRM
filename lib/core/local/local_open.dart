// Banco local só existe onde há FFI (Android/iOS). No web o app é só online.
export 'local_open_stub.dart' if (dart.library.ffi) 'local_open_native.dart';
