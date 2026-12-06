import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session.g.dart';

/// Sessão autenticada. O access token fica só em memória; o refresh fica no armazenamento
/// seguro (mobile) ou num cookie HttpOnly (web). Ver [AuthController].
final class Session {
  const Session({
    required this.accessToken,
    required this.memberId,
    this.offline = false,
  });

  final String accessToken;

  /// Aberta sem rede, a partir da cópia local (até 72 h desde o último sync). Sem token válido:
  /// a primeira chamada com rede volta 401 e renova a sessão pelo refresh guardado.
  final bool offline;

  /// `sub` do token. Usado só para marcar "você" nas telas; o servidor decide o acesso.
  final String memberId;
}

/// Sessão atual; `null` sem login. Preenchida pelo AuthController.
@Riverpod(keepAlive: true)
class SessionController extends _$SessionController {
  @override
  Session? build() => null;

  void signIn(Session session) => state = session;

  void signOut() => state = null;
}
