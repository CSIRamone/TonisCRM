import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/billing/presentation/pix_checkout_page.dart';
import '../../features/commission/presentation/commissions_page.dart';
import '../../features/commission/presentation/settings_page.dart';
import '../../features/design_system_gallery/presentation/gallery_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/subscription/presentation/subscription_page.dart';
import '../../features/team/presentation/team_page.dart';

part 'app_router.g.dart';

/// Rotas do app. Links de e-mail apontam para estas rotas fixas, sem token.
@riverpod
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/cobranca',
        builder: (context, state) => const SubscriptionPage(),
        routes: [
          GoRoute(
            path: 'pix/:invoiceId',
            builder: (context, state) =>
                PixCheckoutPage(invoiceId: state.pathParameters['invoiceId']!),
          ),
        ],
      ),
      GoRoute(path: '/equipe', builder: (context, state) => const TeamPage()),
      GoRoute(
        path: '/configuracoes',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/comissoes',
        builder: (context, state) => const CommissionsPage(),
      ),
      GoRoute(
        path: '/design',
        builder: (context, state) => const GalleryPage(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
