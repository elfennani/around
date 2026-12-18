import 'package:around/app/theme/theme.dart';
import 'package:around/app/router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Around',
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: [Locale('en'), Locale('fr')],
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: .system,
      routerConfig: router,
    );
  }
}
