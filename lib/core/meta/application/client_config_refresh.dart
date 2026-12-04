import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'client_config_providers.dart';

part 'client_config_refresh.g.dart';

/// Intervalo mínimo entre consultas ao `client-config` disparadas pela volta ao app.
const kClientConfigMinRefreshInterval = Duration(minutes: 5);

/// Relógio do app. Substituível em testes.
@Riverpod(keepAlive: true)
DateTime Function() now(Ref ref) => DateTime.now;

/// Consulta de novo quando não há resultado válido ou o último tem [minInterval] ou mais.
bool shouldRefreshOnResume({
  required DateTime? lastSuccess,
  required DateTime now,
  Duration minInterval = kClientConfigMinRefreshInterval,
}) {
  if (lastSuccess == null) return true;
  return now.difference(lastSuccess) >= minInterval;
}

/// Guarda o momento da última consulta bem-sucedida e reconsulta ao voltar ao app.
///
/// O valor anterior segue disponível durante a nova consulta (sem piscar a tela).
@Riverpod(keepAlive: true)
class ClientConfigRefresher extends _$ClientConfigRefresher {
  @override
  DateTime? build() {
    ref.listen(clientConfigProvider, (_, next) {
      if (next.hasValue && !next.isLoading && !next.hasError) {
        state = ref.read(nowProvider)();
      }
    });
    final current = ref.read(clientConfigProvider);
    return current.hasValue && !current.hasError
        ? ref.read(nowProvider)()
        : null;
  }

  /// Chamado quando o app volta ao primeiro plano. Devolve se reconsultou.
  bool onResumed() {
    final config = ref.read(clientConfigProvider);
    final lastSuccess = config.hasError ? null : state;
    if (!shouldRefreshOnResume(
      lastSuccess: lastSuccess,
      now: ref.read(nowProvider)(),
    )) {
      return false;
    }
    ref.invalidate(clientConfigProvider);
    // invalidate só marca como desatualizado; a leitura dispara a nova consulta já.
    ref.read(clientConfigProvider);
    return true;
  }
}
