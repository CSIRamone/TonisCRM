import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/agenda/domain/agenda_models.dart';
import '../../features/agenda/presentation/agenda_detail_page.dart';
import '../../features/agenda/presentation/agenda_form_page.dart';
import '../../features/agenda/presentation/agenda_page.dart';
import '../../features/account/presentation/account_page.dart';
import '../../features/assistant/presentation/assistant_settings_page.dart';
import '../../features/legal/domain/legal_texts.dart';
import '../../features/legal/presentation/legal_page.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/messaging/presentation/sequence_page.dart';
import '../../features/messaging/presentation/templates_page.dart';
import '../../features/auth/presentation/password_setup_page.dart';
import '../../features/auth/presentation/signup_page.dart';
import '../../features/billing/presentation/billing_profile_page.dart';
import '../../features/billing/presentation/pix_checkout_page.dart';
import '../../features/commission/presentation/commissions_page.dart';
import '../../features/commission/presentation/settings_page.dart';
import '../../features/customer/presentation/customer_detail_page.dart';
import '../../features/dashboard/presentation/dashboard_page.dart';
import '../../features/dashboard/presentation/goals_page.dart';
import '../../features/customer/presentation/customer_form_page.dart';
import '../../features/customer/presentation/customers_page.dart';
import '../../features/customer/presentation/import_customers_page.dart';
import '../../features/design_system_gallery/presentation/gallery_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/pipeline/presentation/opportunity_detail_page.dart';
import '../../features/pipeline/presentation/opportunity_form_page.dart';
import '../../features/pipeline/presentation/pipeline_page.dart';
import '../../features/pipeline/presentation/stages_page.dart';
import '../../features/sales/presentation/products_page.dart';
import '../../features/sales/presentation/sale_detail_page.dart';
import '../../features/sales/presentation/sale_form_page.dart';
import '../../features/sales/presentation/sales_page.dart';
import '../../features/subscription/presentation/subscription_page.dart';
import '../../features/sync/presentation/sync_page.dart';
import '../../features/team/presentation/team_page.dart';
import '../auth/auth_controller.dart';
import '../presentation/async_states.dart';
import 'safe_next.dart';

part 'app_router.g.dart';

/// Rotas do app. Links de e-mail apontam para estas rotas fixas, sem token. Sem sessão, as
/// rotas protegidas levam a `/login?next=` (só caminhos da allowlist, ver [safeNext]).
@riverpod
GoRouter appRouter(Ref ref) {
  final auth = ValueNotifier<AuthStatus>(ref.read(authControllerProvider));
  ref.listen(authControllerProvider, (_, next) => auth.value = next);
  final router = GoRouter(
    refreshListenable: auth,
    redirect: (context, state) => authRedirect(auth.value, state.uri),
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/entrando',
        builder: (context, state) => const Scaffold(body: LoadingView()),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) =>
            LoginPage(next: state.uri.queryParameters['next']),
      ),
      GoRoute(
        path: '/cadastro',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: '/primeiro-acesso',
        builder: (context, state) => const PasswordSetupPage(),
      ),
      GoRoute(
        path: '/cobranca',
        builder: (context, state) => const SubscriptionPage(),
        routes: [
          GoRoute(
            path: 'dados',
            builder: (context, state) => const BillingProfilePage(),
          ),
          GoRoute(
            path: 'pix/:invoiceId',
            builder: (context, state) =>
                PixCheckoutPage(invoiceId: state.pathParameters['invoiceId']!),
          ),
        ],
      ),
      GoRoute(path: '/equipe', builder: (context, state) => const TeamPage()),
      GoRoute(
        path: '/clientes',
        builder: (context, state) => const CustomersPage(),
        routes: [
          // Rotas fixas antes de `:id`.
          GoRoute(
            path: 'novo',
            builder: (context, state) => const CustomerFormPage(),
          ),
          GoRoute(
            path: 'importar',
            builder: (context, state) => const ImportCustomersPage(),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                CustomerDetailPage(customerId: state.pathParameters['id']!),
            routes: [
              GoRoute(
                path: 'editar',
                builder: (context, state) =>
                    CustomerEditPage(customerId: state.pathParameters['id']!),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/painel',
        builder: (context, state) => const DashboardPage(),
        routes: [
          GoRoute(
            path: 'metas',
            builder: (context, state) => const GoalsPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/sincronizacao',
        builder: (context, state) => const SyncPage(),
      ),
      GoRoute(
        path: '/mensagens',
        builder: (context, state) => const TemplatesPage(),
        routes: [
          GoRoute(
            path: 'sequencia',
            builder: (context, state) => const SequencePage(),
          ),
        ],
      ),
      GoRoute(
        path: '/pauta',
        builder: (context, state) => const AgendaPage(),
        routes: [
          // Rotas fixas antes de `:id`. `extra` só traz dia/pré-preenchimento (nunca privilégio).
          GoRoute(
            path: 'nova',
            builder: (context, state) => switch (state.extra) {
              final AgendaPrefill p => AgendaFormPage(prefill: p),
              final DateTime d => AgendaFormPage(day: d),
              _ => const AgendaFormPage(),
            },
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                AgendaDetailPage(itemId: state.pathParameters['id']!),
            routes: [
              GoRoute(
                path: 'editar',
                builder: (context, state) =>
                    AgendaEditPage(itemId: state.pathParameters['id']!),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/funil',
        builder: (context, state) => const PipelinePage(),
        routes: [
          // Rotas fixas antes de `:id`.
          GoRoute(
            path: 'nova',
            builder: (context, state) => const OpportunityFormPage(),
          ),
          GoRoute(
            path: 'etapas',
            builder: (context, state) => const StagesPage(),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) => OpportunityDetailPage(
              opportunityId: state.pathParameters['id']!,
            ),
            routes: [
              GoRoute(
                path: 'editar',
                builder: (context, state) => OpportunityEditPage(
                  opportunityId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/vendas',
        builder: (context, state) => const SalesPage(),
        routes: [
          GoRoute(
            path: 'nova',
            builder: (context, state) => const SaleFormPage(),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                SaleDetailPage(saleId: state.pathParameters['id']!),
            routes: [
              GoRoute(
                path: 'editar',
                builder: (context, state) =>
                    SaleEditPage(saleId: state.pathParameters['id']!),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/produtos',
        builder: (context, state) => const ProductsPage(),
      ),
      GoRoute(
        path: '/configuracoes',
        builder: (context, state) => const SettingsPage(),
        routes: [
          GoRoute(
            path: 'ia',
            builder: (context, state) => const AssistantSettingsPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/comissoes',
        builder: (context, state) => const CommissionsPage(),
      ),
      GoRoute(path: '/conta', builder: (context, state) => const AccountPage()),
      GoRoute(
        path: '/termos',
        builder: (context, state) => const LegalPage(document: termsOfUse),
      ),
      GoRoute(
        path: '/privacidade',
        builder: (context, state) => const LegalPage(document: privacyPolicy),
      ),
      GoRoute(
        path: '/design',
        builder: (context, state) => const GalleryPage(),
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    auth.dispose();
  });
  return router;
}

/// Decide o redirecionamento pelo estado do login. Quem já entrou pode abrir as telas de
/// login (elas mesmas levam adiante, depois de mostrar os códigos de recuperação).
@visibleForTesting
String? authRedirect(AuthStatus status, Uri uri) {
  final path = uri.path;
  final isPublic = kPublicPaths.contains(path);
  final next = uri.queryParameters['next'];
  switch (status) {
    case AuthStatus.restoring:
      if (isPublic || path == '/entrando') return null;
      return Uri(path: '/entrando', queryParameters: {'next': path}).toString();
    case AuthStatus.signedOut:
      if (isPublic) return null;
      final target = path == '/entrando' ? safeNext(next) : safeNext(path);
      return target == '/'
          ? '/login'
          : Uri(path: '/login', queryParameters: {'next': target}).toString();
    case AuthStatus.signedIn:
      if (path == '/entrando') return safeNext(next);
      return null;
  }
}
