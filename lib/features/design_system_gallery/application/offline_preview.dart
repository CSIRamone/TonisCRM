import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'offline_preview.g.dart';

/// Simula o estado offline na galeria. O estado real virá do módulo de sync.
@riverpod
class OfflinePreview extends _$OfflinePreview {
  @override
  bool build() => false;

  void toggle() => state = !state;
}
