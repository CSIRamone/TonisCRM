// Ponto de entrada só para o check de exclusão da UI de cobrança. Não é publicado.
//
// Preenche a sessão com um valor que o compilador não conhece (vem da URL em tempo de
// execução). Sem isso, como o login ainda não existe, o dart2js prova que a sessão é
// sempre nula e remove as telas logadas inteiras, e o check não provaria nada.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tonis_crm/app.dart';
import 'package:tonis_crm/core/session/session.dart';

void main() {
  final container = ProviderContainer();
  final token = Uri.base.queryParameters['probe'];
  if (token != null) {
    container
        .read(sessionControllerProvider.notifier)
        .signIn(Session(accessToken: token, memberId: token));
  }
  runApp(
    UncontrolledProviderScope(container: container, child: const TonisCrmApp()),
  );
}
