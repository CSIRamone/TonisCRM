import 'api_exception.dart';

/// Política de nova tentativa automática dos providers (Riverpod).
///
/// Só falha de rede é repetida (até 3 vezes, com espera crescente). Erro de negócio
/// (403, 409...) e resposta fora do contrato não mudam sozinhos: mostrar logo.
Duration? apiRetry(int retryCount, Object error) {
  if (error is! NetworkFailure || retryCount >= 3) return null;
  return Duration(milliseconds: 500 * (1 << retryCount));
}
