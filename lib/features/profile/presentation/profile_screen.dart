import 'package:around/features/profile/application/proflle_state.dart';
import 'package:around/features/profile/data/log_out_mutation.dart';
import 'package:around/features/profile/data/profile_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/logged_out_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Widget buildLogOutButton(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final logOutState = ref.watch(logOutMutation);

    return Material(
      child: InkWell(
        onTap: logOutState is MutationPending
            ? null
            : () => logOutMutation.run(
                ref,
                (tx) async => await logOutMutationAction(ref, tx),
              ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          child: Row(
            spacing: 16,
            children: [
              logOutMutation is MutationPending
                  ? SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.error,
                      ),
                    )
                  : Icon(Icons.logout_sharp, color: theme.colorScheme.error),
              Text("Log out", style: TextStyle(color: theme.colorScheme.error)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final query = ref.watch(profileProvider);

    if (query.isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (query.hasError) {
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(child: Text("Error: ${query.error}")),
        ),
      );
    }

    final profileState = query.requireValue;

    if (profileState is ProfileUnauthenticated) {
      return LoggedOutScreen();
    }

    final profile = (profileState as ProfileAuthenticated);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                spacing: 16,
                children: [
                  if (profile.avatar == null)
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Icon(
                        Icons.person_sharp,
                        size: 48,
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                    )
                  else
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(999),
                      child: CachedNetworkImage(
                        imageUrl: profile.avatar!,
                        width: 96,
                        height: 96,
                        fit: .cover,
                      ),
                    ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Text(
                          profile.fullname,
                          style: theme.textTheme.titleLarge,
                        ),
                        Text(
                          profile.email,
                          style: TextStyle(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Divider(
              indent: 16,
              endIndent: 16,
              height: 1,
              color: theme.colorScheme.outlineVariant,
            ),

            buildLogOutButton(context, ref),
          ],
        ),
      ),
    );
  }
}
