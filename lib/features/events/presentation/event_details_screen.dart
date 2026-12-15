import 'package:around/core/extensions/String+Capitalize.dart';
import 'package:around/core/extensions/String+DateDisplayFormat.dart';
import 'package:around/core/widgets/icon_button.dart';
import 'package:around/core/widgets/pill.dart';
import 'package:around/core/widgets/truncated_text.dart';
import 'package:around/features/events/data/event_provider.dart';
import 'package:around/features/saved/application/saved_screen_state.dart';
import 'package:around/features/saved/data/save_event_mutation.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class EventDetailsScreen extends ConsumerWidget {
  final String id;

  const EventDetailsScreen({super.key, required this.id});

  Widget buildSaveButton(WidgetRef ref) {
    final saveEventMutationById = saveEventMutation(id);
    final saveEventState = ref.watch(saveEventMutationById);
    final savedScreenState = ref.watch(savedScreenStateProvider);

    final isSaved =
        savedScreenState.hasValue &&
        savedScreenState.requireValue is SavedScreenSuccess &&
        (savedScreenState.requireValue as SavedScreenSuccess).events.any(
          (ev) => ev.id == id,
        );

    final isPending =
        !savedScreenState.hasValue ||
        savedScreenState.requireValue is SavedScreenNotAuthenticated ||
        saveEventState.isPending ||
        savedScreenState.isRefreshing;

    return AppIconButton(
      onTap: isPending
          ? null
          : () => saveEventMutationById.run(
              ref,
              (tx) async => await saveEventTransaction(tx, ref, id),
            ),
      icon: !isSaved ? Icons.bookmark_outline_sharp : Icons.bookmark_sharp,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(eventProvider(id));
    final theme = Theme.of(context);

    if (query.isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    } else if (query.hasError) {
      return Scaffold(body: Center(child: Text(query.error.toString())));
    }

    final event = query.value!;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Stack(
                        children: [
                          AspectRatio(
                            aspectRatio: 1,
                            child: CachedNetworkImage(
                              fit: .cover,
                              imageUrl: event.images[0],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          spacing: 24,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    spacing: 8,
                                    crossAxisAlignment: .start,
                                    children: [
                                      Row(
                                        spacing: 4,
                                        children: [
                                          Pill(
                                            child: Text(
                                              event.startsAt.toDisplayFormat(),
                                            ),
                                          ),
                                          Pill(child: Text(event.category)),
                                          Pill(
                                            child: Text(
                                              event.city.capitalize(),
                                            ),
                                          ),
                                        ],
                                      ),

                                      Text(
                                        event.title,
                                        style: theme.textTheme.titleLarge,
                                      ),
                                    ],
                                  ),
                                ),
                                buildSaveButton(ref),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: .stretch,
                              spacing: 8,
                              children: [
                                Text(
                                  "About this event",
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                TruncatedText(
                                  event.description,
                                  style: TextStyle(height: 1.66),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: .stretch,
                              spacing: 8,
                              children: [
                                Text(
                                  "Venue",
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment: .start,
                                    spacing: 16,
                                    children: [
                                      Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          color: theme
                                              .colorScheme
                                              .surfaceContainer,
                                        ),
                                        child: event.venue.image != null
                                            ? CachedNetworkImage(
                                                imageUrl: event.venue.image!,
                                              )
                                            : Container(),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                          ),
                                          child: Column(
                                            crossAxisAlignment: .stretch,
                                            children: [
                                              Text(
                                                event.venue.name,
                                                style:
                                                    theme.textTheme.titleMedium,
                                              ),
                                              Text(event.venue.address),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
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
              ),

              Container(
                width: .infinity,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12,
                      color: Colors.black.withValues(
                        alpha: theme.brightness == .light ? 0.07 : 0,
                      ),
                    ),
                  ],
                  border: BoxBorder.fromLTRB(
                    top: BorderSide(
                      color: theme.brightness == .light
                          ? Colors.transparent
                          : theme.colorScheme.outlineVariant,
                    ),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(16),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text("Price", style: theme.textTheme.labelSmall),
                            Text(
                              event.price == 0 ? "Free" : "${event.price} DH",
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: .w900,
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        FilledButton(
                          onPressed: () => launchUrl(Uri.parse(event.website)),
                          child: Row(
                            spacing: 8,
                            children: [
                              Text("Visit Website"),
                              Icon(Icons.open_in_new_sharp),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 16,
            left: 16,
            child: SafeArea(
              bottom: false,
              right: false,
              child: AppIconButton(icon: Icons.arrow_back, onTap: context.pop),
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: SafeArea(
              bottom: false,
              left: false,
              child: AppIconButton(icon: Icons.share, onTap: () {}),
            ),
          ),
        ],
      ),
    );
  }
}
