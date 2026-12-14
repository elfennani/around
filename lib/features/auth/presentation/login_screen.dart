import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(24, 48, 24, 24),
          child: Column(
            spacing: 32,
            children: [
              Column(
                crossAxisAlignment: .stretch,
                children: [
                  Text(
                    "Login",
                    style: theme.textTheme.headlineLarge?.copyWith(),
                  ),
                  Opacity(
                    opacity: 0.66,
                    child: Text(
                      "Enter you credentials to access your acccount",
                      style: TextStyle(fontStyle: .italic),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(vertical: 24),
                  child: Column(
                    spacing: 24,
                    children: [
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
                    ],
                  ),
                ),
              ),
              Column(
                spacing: 8,
                children: [
                  Row(
                    mainAxisAlignment: .center,
                    spacing: 4,
                    children: [
                      Opacity(opacity: 0.66, child: Text("Not registered?")),
                      Material(
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(999),
                          child: Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Text(
                              "Sign up",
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
                      onPressed: () {},
                      child: Text(
                        "Sign in",
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 16,
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
