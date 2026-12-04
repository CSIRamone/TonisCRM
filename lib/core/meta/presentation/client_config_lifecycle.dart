import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/client_config_refresh.dart';

/// Repassa a volta ao primeiro plano para [ClientConfigRefresher]. Sem regra aqui.
class ClientConfigLifecycle extends ConsumerStatefulWidget {
  const ClientConfigLifecycle({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ClientConfigLifecycle> createState() =>
      _ClientConfigLifecycleState();
}

class _ClientConfigLifecycleState extends ConsumerState<ClientConfigLifecycle> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    // Cria o refresher já na abertura, para registrar a primeira consulta.
    ref.read(clientConfigRefresherProvider);
    _listener = AppLifecycleListener(
      onResume: () =>
          ref.read(clientConfigRefresherProvider.notifier).onResumed(),
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
