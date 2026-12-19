import 'dart:math';

import 'package:around/features/profile/application/proflle_state.dart';
import 'package:around/features/profile/data/log_out_mutation.dart';
import 'package:around/features/profile/data/profile_provider.dart';
import 'package:around/features/profile/data/update_avatar_mutation.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/logged_out_screen.dart';
import '../../../l10n/app_localizations.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  var imageVersion = 1;

  Widget buildLogOutButton(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final logOutState = ref.watch(logOutMutation);
    final intl = AppLocalizations.of(context)!;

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
                      child: CircularProgressIndicator(),
                    )
                  : Icon(
                      Icons.logout_sharp,
                      color: theme.colorScheme.onSurface,
                    ),
              Text(intl.logout),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = ref.watch(profileProvider);
    final updateAvatarState = ref.watch(updateAvatarMutation);
    final intl = AppLocalizations.of(context)!;

    if (query.isLoading && !query.hasValue) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (query.hasError) {
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(child: Text("${intl.error}: ${query.error}")),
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
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                spacing: 16,
                children: [
                  Stack(
                    clipBehavior: .none,
                    children: [
                      if (profile.avatar == null)
                        Container(
                          width: 64,
                          height: 64,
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
                            cacheKey: 'profile-avatar-$imageVersion',
                            imageUrl: profile.avatar!,
                            width: 64,
                            height: 64,
                            fit: .cover,
                          ),
                        ),

                      Positioned(
                        bottom: -6,
                        right: -6,
                        child: SizedBox(
                          child: Material(
                            color: theme.colorScheme.background,
                            borderRadius: BorderRadius.circular(999),
                            elevation: 4,
                            shadowColor: Colors.black.withValues(alpha: 0.12),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(999),
                                border: BoxBorder.all(
                                  width: 1,
                                  color: theme.colorScheme.outline,
                                ),
                              ),
                              child: InkWell(
                                onTap: updateAvatarState.isPending
                                    ? null
                                    : () => updateAvatarMutation.run(ref, (
                                        tx,
                                      ) async {
                                        await updateAvatarTransaction(ref, tx);

                                        // Invalidating the image cache is not enough, I need to force remount the image widget
                                        setState(() {
                                          imageVersion = Random().nextInt(
                                            99999,
                                          );
                                        });
                                      }),
                                borderRadius: BorderRadius.circular(999),
                                splashColor: theme.colorScheme.primary
                                    .withValues(alpha: 0.12),
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Opacity(
                                    opacity:
                                        updateAvatarState is MutationPending
                                        ? 0.5
                                        : 1,
                                    child: updateAvatarState is MutationPending
                                        ? SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 1,
                                            ),
                                          )
                                        : Icon(
                                            Icons.edit_sharp,
                                            size: 12,
                                            color: theme.colorScheme.outline,
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Text(
                          profile.fullname,
                          style: theme.textTheme.headlineSmall,
                        ),
                        Row(
                          spacing: 4,
                          crossAxisAlignment: .center,
                          children: [
                            Icon(Icons.alternate_email_sharp, size: 16),
                            Text(
                              profile.email,
                              style: TextStyle(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Column(
              children: [
                Material(
                  child: InkWell(
                    onTap: () => context.push("/tickets"),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 24,
                      ),
                      child: Row(
                        spacing: 16,
                        children: [
                          Icon(Icons.event, color: theme.colorScheme.onSurface),
                          Text(intl.my_tickets),
                        ],
                      ),
                    ),
                  ),
                ),

                buildLogOutButton(context, ref),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
