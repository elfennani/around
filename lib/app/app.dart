import 'package:around/app/theme/theme.dart';
import 'package:around/app/router.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Around',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: .system,
      routerConfig: router,
    );
  }
}