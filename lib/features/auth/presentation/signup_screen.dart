import 'package:around/core/utils/show_snackbar_error.dart';
import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/auth/data/signUpMutation.dart';
import 'package:around/features/profile/data/profile_provider.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends ConsumerWidget {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatController = TextEditingController();

  SignUpScreen({super.key});

  Future<void> onSignUp(BuildContext context, WidgetRef ref) async {
    if (firstNameController.text.trim().isEmpty ||
        lastNameController.text.trim().isEmpty) {
      showSnackBarError(context, "First and last name are required");
      return;
    }

    // NOTE: Lazy to do regex validation
    if (emailController.text.trim().isEmpty ||
        !emailController.text.contains("@")) {
      showSnackBarError(context, "E-mail is required");
      return;
    }

    if (passwordController.text.length < 8) {
      showSnackBarError(context, "Password must at least be 8 characters long");
      return;
    }

    if (passwordController.text != repeatController.text) {
      showSnackBarError(context, "Passwords do not match");
      return;
    }

    signUpMutation.run(ref, (tx) async {
      final authRepo = tx.get(authRepositoryProvider);
      await authRepo.signUp(
        fullname:
            "${firstNameController.text.trim()} ${lastNameController.text.trim()}",
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      ref.invalidate(savedScreenStateProvider, asReload: true);
      ref.invalidate(profileProvider, asReload: true);

      if (context.mounted) {
        context.go("/");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Signed up successfully'),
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
    final signUpState = ref.watch(signUpMutation);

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
                      "Sign up",
                      style: theme.textTheme.headlineLarge?.copyWith(),
                    ),
                    Opacity(
                      opacity: 0.66,
                      child: Text(
                        "Enter your information to create a new account",
                        style: TextStyle(fontStyle: .italic),
                      ),
                    ),
                  ],
                ),
                Column(
                  spacing: 24,
                  children: [
                    Row(
                      spacing: 24,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .stretch,
                            spacing: 8,
                            children: [
                              Text(
                                "First name",
                                style: theme.textTheme.labelLarge?.copyWith(
                                  height: 1,
                                ),
                              ),
                              TextFormField(
                                autofocus: true,
                                style: theme.textTheme.bodyMedium,
                                controller: firstNameController,
                                decoration: InputDecoration(hintText: "John"),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .stretch,
                            spacing: 8,
                            children: [
                              Text(
                                "last name",
                                style: theme.textTheme.labelLarge?.copyWith(
                                  height: 1,
                                ),
                              ),
                              TextFormField(
                                style: theme.textTheme.bodyMedium,
                                controller: lastNameController,
                                decoration: InputDecoration(hintText: "Smith"),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          "E-mail",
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
                          "Password",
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
                            hintText: "Your password",
                            suffixIcon: Icon(Icons.password),
                          ),
                        ),
                      ],
                    ),

                    Column(
                      crossAxisAlignment: .stretch,
                      spacing: 8,
                      children: [
                        Text(
                          "Repeat Password",
                          style: theme.textTheme.labelLarge?.copyWith(
                            height: 1,
                          ),
                        ),
                        TextFormField(
                          style: theme.textTheme.bodyMedium,
                          controller: repeatController,
                          obscureText: true,
                          obscuringCharacter: "•",
                          decoration: InputDecoration(
                            hintText: "Repeat your password",
                            suffixIcon: Icon(Icons.replay),
                          ),
                        ),
                      ],
                    ),
                    if (signUpState is MutationError)
                      Text("Failed to sign in: ${signUpState.error}"),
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
                          child: Text("Already registered?"),
                        ),
                        Material(
                          child: InkWell(
                            onTap: () => context.pushReplacement("/auth/login"),
                            borderRadius: BorderRadius.circular(999),
                            child: Padding(
                              padding: EdgeInsetsGeometry.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Text(
                                "Log in",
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
                        onPressed: signUpState is MutationPending
                            ? null
                            : () => onSignUp(context, ref),
                        child: switch (signUpState) {
                          MutationPending() => SizedBox(
                            width: 32,
                            height: 32,
                            child: CircularProgressIndicator(),
                          ),
                          _ => Text(
                            "Sign up",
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
