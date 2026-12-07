import '../network/api_client.dart';
import '../network/api_exception.dart';
import 'auth_models.dart';

/// Rotas `/v1/auth/*`. [_auth] é o cliente sem token (no web, com cookies); [_api] é o
/// cliente com o access token (step-up).
class AuthRepository {
  AuthRepository(this._auth, this._api, {required this.client});

  final ApiClient _auth;
  final ApiClient _api;

  /// `WEB` (refresh no cookie) ou `MOBILE` (refresh no corpo).
  final String client;

  Future<void> startSignup({
    required String companyName,
    required String segment,
    required String displayName,
    required String email,
  }) => _auth.send(
    'POST',
    '/v1/auth/signup',
    body: {
      'companyName': companyName,
      'segment': segment,
      'displayName': displayName,
      'email': email,
    },
  );

  Future<void> startPasswordSetup(String email) =>
      _auth.send('POST', '/v1/auth/password-setup', body: {'email': email});

  Future<MfaChallenge> verifyEmail({
    required String email,
    required String code,
    required String password,
    required int termsVersion,
    String? displayName,
  }) async => MfaChallenge.fromJson(
    _required(
      await _auth.send(
        'POST',
        '/v1/auth/verify-email',
        body: {
          'email': email,
          'code': code,
          'password': password,
          'termsVersion': termsVersion,
          if (displayName != null && displayName.isNotEmpty)
            'displayName': displayName,
        },
      ),
    ),
  );

  Future<MfaChallenge> login(String email, String password) async =>
      MfaChallenge.fromJson(
        _required(
          await _auth.send(
            'POST',
            '/v1/auth/login',
            body: {'email': email, 'password': password},
          ),
        ),
      );

  Future<AuthTokens> completeMfa(
    String challengeToken, {
    String? code,
    String? recoveryCode,
  }) async => AuthTokens.fromJson(
    _required(
      await _auth.send(
        'POST',
        '/v1/auth/mfa',
        body: {
          'challengeToken': challengeToken,
          'code': ?code,
          'recoveryCode': ?recoveryCode,
          'client': client,
        },
      ),
    ),
  );

  /// Mobile envia o token guardado; web manda só o cookie.
  Future<AuthTokens> refresh(String? refreshToken) async => AuthTokens.fromJson(
    _required(
      await _auth.send(
        'POST',
        '/v1/auth/refresh',
        body: refreshToken == null ? null : {'refreshToken': refreshToken},
      ),
    ),
  );

  Future<void> logout(String? refreshToken) => _auth.send(
    'POST',
    '/v1/auth/logout',
    body: refreshToken == null ? null : {'refreshToken': refreshToken},
  );

  Future<AuthTokens> stepUp({String? code, String? recoveryCode}) async =>
      AuthTokens.fromJson(
        _required(
          await _api.send(
            'POST',
            '/v1/auth/step-up',
            body: {'code': ?code, 'recoveryCode': ?recoveryCode},
          ),
        ),
      );

  static Map<String, dynamic> _required(Map<String, dynamic>? body) =>
      body ?? (throw const UnexpectedResponse(204));
}
