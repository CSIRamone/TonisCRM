import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session.g.dart';

/// Sessão autenticada. O access token fica só em memória; o refresh fica no armazenamento
/// seguro (mobile) ou num cookie HttpOnly (web). Ver [AuthController].
final class Session {
  const Session({required this.accessToken, required this.memberId});

  final String accessToken;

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
