import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/meta/presentation/client_config_lifecycle.dart';
import 'core/router/app_router.dart';
import 'core/theme/concrete_theme.dart';
import 'features/app_update/presentation/update_required_page.dart';
import 'features/sync/presentation/sync_page.dart';

class TonisCrmApp extends ConsumerWidget {
  const TonisCrmApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: "Toni's CRM",
      debugShowCheckedModeBanner: false,
      theme: ConcreteTheme.light(),
      darkTheme: ConcreteTheme.dark(),
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(appRouterProvider),
      builder: (context, child) => ClientConfigLifecycle(
        child: UpdateGateScope(
          child: SyncBanner(
            onOpen: () => ref.read(appRouterProvider).push('/sincronizacao'),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
