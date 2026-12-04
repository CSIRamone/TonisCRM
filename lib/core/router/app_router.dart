import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/design_system_gallery/presentation/gallery_page.dart';

part 'app_router.g.dart';

/// Rotas do app. `/cobranca` e o login entram nas próximas iterações.
@riverpod
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const GalleryPage()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
