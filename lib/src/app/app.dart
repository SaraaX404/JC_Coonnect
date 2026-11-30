import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_connect_app/l10n/l10n.dart';
import 'package:jc_connect_app/src/app/router.dart';
import 'package:jc_connect_app/src/core/session/token_store.dart';
import 'package:jc_connect_app/src/core/theme/jc_theme.dart';
import 'package:material_ui/material_ui.dart';

class JcConnectApp extends ConsumerStatefulWidget {
  const JcConnectApp({super.key});

  @override
  ConsumerState<JcConnectApp> createState() => _JcConnectAppState();
}

class _JcConnectAppState extends ConsumerState<JcConnectApp> {
  // One router per app instance, so tests never share navigation state.
  late final GoRouter _router = createRouter(
    sessionExpired: ref.read(sessionExpiredProvider),
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    onGenerateTitle: (context) => context.l10n.appName,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    debugShowCheckedModeBanner: false,
    theme: jcTheme(),
    routerConfig: _router,
  );
}
