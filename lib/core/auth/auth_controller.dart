import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../network/api_client.dart';
import '../network/api_config.dart';
import '../network/api_exception.dart';
import '../network/credentials_client.dart';
import '../network/network_providers.dart';
import '../session/session.dart';
import '../sync/sync_controller.dart';
import 'auth_models.dart';
import 'auth_repository.dart';
import 'refresh_token_store.dart';

part 'auth_controller.g.dart';

/// Cliente das rotas de login: sem access token; no web, com cookies e `X-Tonis-Client`.
@Riverpod(keepAlive: true)
ApiClient authApiClient(Ref ref) {
  final http = credentialsClient();
  ref.onDispose(http.close);
  return ApiClient(
    baseUrl: parseApiBaseUrl(kApiBaseUrl),
    httpClient: http,
    defaultHeaders: kIsWeb ? const {'X-Tonis-Client': 'web'} : const {},
  );
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepository(
  ref.watch(authApiClientProvider),
  ref.watch(apiClientProvider),
  client: kIsWeb ? 'WEB' : 'MOBILE',
);

@Riverpod(keepAlive: true)
RefreshTokenStore refreshTokenStore(Ref ref) =>
    kIsWeb ? const CookieRefreshTokenStore() : SecureRefreshTokenStore();

enum AuthStatus { restoring, signedIn, signedOut }

/// Estado do login. A sessão em memória (token de acesso) fica em [SessionController].
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  Future<bool>? _refreshing;

  @override
  AuthStatus build() {
    // Ao abrir o app, tenta retomar a sessão (refresh guardado ou cookie).
    Future.microtask(restore);
    return AuthStatus.restoring;
  }

  AuthRepository get _repo => ref.read(authRepositoryProvider);
  RefreshTokenStore get _store => ref.read(refreshTokenStoreProvider);

  Future<void> restore() async {
    if (!kIsWeb && await _store.read() == null) {
      _signedOut();
      return;
    }
    await refresh();
  }

  /// Conclui o MFA e abre a sessão. Devolve os códigos de recuperação (só no cadastro do TOTP).
  Future<List<String>?> completeMfa(
    String challengeToken, {
    String? code,
    String? recoveryCode,
  }) async {
    final tokens = await _repo.completeMfa(
      challengeToken,
      code: code,
      recoveryCode: recoveryCode,
    );
    await _apply(tokens);
    return tokens.recoveryCodes;
  }

  /// Troca o refresh token. Chamadas simultâneas compartilham a mesma troca (o token é rotativo).
  Future<bool> refresh() =>
      _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<bool> _doRefresh() async {
    try {
      final stored = await _store.read();
      if (!kIsWeb && stored == null) {
        _signedOut();
        return false;
      }
      await _apply(await _repo.refresh(stored));
      return true;
    } on ApiProblem catch (e) {
      if (e.status == 401 || e.status == 400) {
        await _store.write(null);
        _signedOut();
        return false;
      }
      rethrow;
    } on NetworkFailure {
      // Sem rede: mantém o que houver; nada de deslogar por falta de conexão.
      if (state == AuthStatus.restoring) await _resumeOffline();
      return false;
    }
  }

  /// Confirma o MFA de novo (escritas sensíveis). Lança [ApiProblem] se o código não vale.
  Future<void> stepUp({String? code, String? recoveryCode}) async {
    final tokens = await _repo.stepUp(code: code, recoveryCode: recoveryCode);
    final session = ref.read(sessionControllerProvider);
    if (session == null) return;
    ref
        .read(sessionControllerProvider.notifier)
        .signIn(
          Session(accessToken: tokens.accessToken, memberId: session.memberId),
        );
  }

  Future<void> logout() async {
    final stored = await _store.read();
    try {
      await _repo.logout(stored);
    } on ApiException {
      // Sai localmente mesmo sem falar com o servidor.
    }
    await _store.write(null);
    _signedOut();
  }

  Future<void> _apply(AuthTokens tokens) async {
    if (tokens.refreshToken != null) await _store.write(tokens.refreshToken);
    ref
        .read(sessionControllerProvider.notifier)
        .signIn(
          Session(accessToken: tokens.accessToken, memberId: tokens.memberId),
        );
    if (ref.mounted) state = AuthStatus.signedIn;
  }

  /// Abrindo o app sem rede: entra com a cópia local se ela for desta pessoa e estiver na janela
  /// de 72 h (o refresh guardado já foi conferido em [restore]). Senão, pede login.
  Future<void> _resumeOffline() async {
    final member = kIsWeb ? null : await ref.read(offlineResumeProvider)();
    if (member == null || !ref.mounted) {
      _signedOut();
      return;
    }
    ref
        .read(sessionControllerProvider.notifier)
        .signIn(Session(accessToken: '', memberId: member, offline: true));
    state = AuthStatus.signedIn;
  }

  void _signedOut() {
    ref.read(sessionControllerProvider.notifier).signOut();
    if (ref.mounted) state = AuthStatus.signedOut;
  }
}
