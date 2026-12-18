import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

class LoggedOutScreen extends StatelessWidget {
  const LoggedOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final intl = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Text(intl.not_signed_in),
                FilledButton(
                  onPressed: () => context.push("/auth/login"),
                  child: Text(intl.sign_in),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
