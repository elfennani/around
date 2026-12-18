import 'package:around/core/utils/show_snackbar_error.dart';
import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/auth/data/login_mutation.dart';
import 'package:around/features/profile/data/profile_provider.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';

class LoginScreen extends ConsumerWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginScreen({super.key});

  Future<void> onLogin(BuildContext context, WidgetRef ref) async {
    final intl = AppLocalizations.of(context)!;

    if (emailController.text.trim().isEmpty) {
      showSnackBarError(context, intl.email_required);
      return;
    }

    if (!emailController.text.contains("@")) {
      showSnackBarError(context, intl.email_required);
      return;
    }

    if (passwordController.text.trim().isEmpty) {
      showSnackBarError(context, intl.password_required);
      return;
    }

    loginMutation.run(ref, (tx) async {
      final authRepo = tx.get(authRepositoryProvider);
      await authRepo.signIn(emailController.text, passwordController.text);

      ref.invalidate(savedScreenStateProvider, asReload: true);
      ref.invalidate(profileProvider, asReload: true);

      if (context.mounted) {
        context.go("/");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(intl.login_successful),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final loginState = ref.watch(loginMutation);
    final intl = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.fromLTRB(24, 24, 24, 24),
            child: Column(
              spacing: 32,
              children: [
                Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    Transform.translate(
                      offset: Offset(-16, 0),
                      child: Align(
                        alignment: .topStart,
                        child: IconButton(
                          onPressed: context.pop,
                          icon: Icon(
                            Icons.arrow_back,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                    Container(height: 8),
                    Text(
                      intl.login_screen_title,
                      style: theme.textTheme.headlineLarge?.copyWith(),
                    ),
                    Opacity(
                      opacity: 0.66,
                      child: Text(
                        intl.login_screen_description,
                        style: TextStyle(fontStyle: .italic),
                      ),
                    ),
                  ],
                ),
                Column(
                  spacing: 24,
                  children: [
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.email_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          controller: emailController,
                          keyboardType: .emailAddress,
                          decoration: InputDecoration(
                            hintText: "john.smith@example.xyz",
                            suffixIcon: Icon(Icons.alternate_email_sharp),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          intl.password_label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          controller: passwordController,
                          obscureText: true,
                          obscuringCharacter: "•",
                          decoration: InputDecoration(
                            hintText: intl.password_field_placeholder,
                            suffixIcon: Icon(Icons.password),
                          ),
                        ),
                      ],
                    ),

                    if (loginState is MutationError)
                      Text("${intl.sign_in_failed}: ${loginState.error}"),
                  ],
                ),
                Column(
                  spacing: 8,
                  children: [
                    Row(
                      mainAxisAlignment: .center,
                      spacing: 4,
                      children: [
                        Opacity(
                          opacity: 0.66,
                          child: Text(intl.not_registered),
                        ),
                        Material(
                          child: InkWell(
                            onTap: () =>
                                context.pushReplacement("/auth/signup"),
                            borderRadius: BorderRadius.circular(999),
                            child: Padding(
                              padding: EdgeInsetsGeometry.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Text(
                                intl.sign_up_button_label,
                                style: TextStyle(
                                  color: theme.colorScheme.primary,
                                  fontStyle: .italic,
                                  decoration: .underline,
                                  fontWeight: .w500,
                                  decorationColor: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: .infinity,
                      height: 60,
                      child: FilledButton(
                        style: ButtonStyle(),
                        onPressed: loginState is MutationPending
                            ? null
                            : () => onLogin(context, ref),
                        child: switch (loginState) {
                          MutationPending() => SizedBox(
                            width: 32,
                            height: 32,
                            child: CircularProgressIndicator(),
                          ),
                          _ => Text(
                            intl.sign_in,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 16,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
