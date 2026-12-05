import 'dart:convert';

/// Desafio de MFA depois da senha ou do código por e-mail.
final class MfaChallenge {
  const MfaChallenge({
    required this.challengeToken,
    required this.enroll,
    required this.expiresAt,
    this.enrollment,
  });

  factory MfaChallenge.fromJson(Map<String, dynamic> json) {
    final e = json['enrollment'];
    return MfaChallenge(
      challengeToken: json['challengeToken'] as String,
      enroll: json['mfa'] == 'ENROLL',
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      enrollment: e is Map<String, dynamic> ? TotpEnrollment.fromJson(e) : null,
    );
  }

  final String challengeToken;

  /// Primeira vez: cadastrar o TOTP no app autenticador.
  final bool enroll;
  final DateTime expiresAt;
  final TotpEnrollment? enrollment;
}

final class TotpEnrollment {
  const TotpEnrollment({
    required this.secret,
    required this.otpauthUri,
    required this.qrPngBase64,
  });

  factory TotpEnrollment.fromJson(Map<String, dynamic> json) => TotpEnrollment(
    secret: json['secret'] as String,
    otpauthUri: json['otpauthUri'] as String,
    qrPngBase64: json['qrPngBase64'] as String,
  );

  final String secret;
  final String otpauthUri;
  final String qrPngBase64;

  /// Segredo em grupos de 4 para digitar.
  String get groupedSecret {
    final b = StringBuffer();
    for (var i = 0; i < secret.length; i += 4) {
      if (i > 0) b.write(' ');
      b.write(
        secret.substring(i, i + 4 > secret.length ? secret.length : i + 4),
      );
    }
    return b.toString();
  }
}

final class AuthTokens {
  const AuthTokens({
    required this.accessToken,
    this.refreshToken,
    this.recoveryCodes,
  });

  factory AuthTokens.fromJson(Map<String, dynamic> json) => AuthTokens(
    accessToken: json['accessToken'] as String,
    refreshToken: json['refreshToken'] as String?,
    recoveryCodes: (json['recoveryCodes'] as List<dynamic>?)?.cast<String>(),
  );

  final String accessToken;

  /// Só no mobile (no web fica no cookie).
  final String? refreshToken;

  /// Só no cadastro do TOTP: mostrar uma vez.
  final List<String>? recoveryCodes;

  /// `sub` do token (o membro). Só leitura para a tela; quem valida é o servidor.
  String get memberId {
    final parts = accessToken.split('.');
    if (parts.length != 3) throw const FormatException('Token inválido');
    final payload = jsonDecode(
      utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
    );
    if (payload is! Map<String, dynamic> || payload['sub'] is! String) {
      throw const FormatException('Token sem sub');
    }
    return payload['sub'] as String;
  }
}
