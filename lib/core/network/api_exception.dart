/// Falhas de chamada à API. As telas decidem a mensagem pelo tipo e pelo [ApiProblem.code].
sealed class ApiException implements Exception {
  const ApiException();
}

/// Erro de negócio do servidor (RFC 9457, `application/problem+json`).
final class ApiProblem extends ApiException {
  const ApiProblem({
    required this.status,
    required this.code,
    required this.title,
    this.type,
  });

  final int status;

  /// Código estável, ex. `step-up-required`. Base para traduzir a mensagem.
  final String code;
  final String title;
  final String? type;

  @override
  String toString() => 'ApiProblem($status, $code)';
}

/// Sem conexão, DNS, TLS ou tempo esgotado. O app segue offline quando der.
final class NetworkFailure extends ApiException {
  const NetworkFailure(this.reason);

  final String reason;

  @override
  String toString() => 'NetworkFailure($reason)';
}

/// Resposta fora do contrato (ex. HTML de proxy, JSON inválido).
final class UnexpectedResponse extends ApiException {
  const UnexpectedResponse(this.status);

  final int status;

  @override
  String toString() => 'UnexpectedResponse($status)';
}
