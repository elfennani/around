import 'dart:math';

import 'package:around/core/extensions/String+Capitalize.dart';
import 'package:around/core/extensions/String+DateDisplayFormat.dart';
import 'package:around/core/utils/show_snackbar_error.dart';
import 'package:around/core/widgets/event_list_item.dart';
import 'package:around/core/widgets/icon_button.dart';
import 'package:around/core/widgets/pill.dart';
import 'package:around/core/widgets/truncated_text.dart';
import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/events/data/event_provider.dart';
import 'package:around/features/events/presentation/widgets/venue_card.dart';
import 'package:around/features/saved/application/saved_screen_state.dart';
import 'package:around/features/saved/data/save_event_mutation.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:around/features/tickets/data/book_ticket_mutation.dart';
import 'package:around/features/tickets/data/tickets_provider.dart';
import 'package:around/features/tickets/presentation/get_ticket_sheet.dart';
import 'package:around/features/tickets/presentation/ticket_pass_dialog.dart';
import 'package:around/shared/models/category.dart';
import 'package:around/shared/models/city.dart';
import 'package:around/shared/models/venue.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';

class EventDetailsScreen extends ConsumerStatefulWidget {
  final String id;

  const EventDetailsScreen({super.key, required this.id});

  @override
  ConsumerState<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends ConsumerState<EventDetailsScreen> {
  int currentPage = 0;
  double offset = 0;
  final ScrollController scrollController = ScrollController();

  final fakeEvent = Event(
    id: "event-id",
    title: "Sample Event",
    startsAt: DateTime.now(),
    category: "Sports",
    price: 128,
    description: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since 1966.",
    website: "https://www.google.com",
    city: "Oujda",
    venue: Venue(
      id: 1,
      city: City(
        id: "city_id",
        name: "Oujda",
        country: "Morocco",
        latitude: 0,
        longitude: 0,
      ),
      name: "Sample Venue Name",
      address: "123 Example Street Address",
      coordinates: (0, 0),
    ),
    images: ["https://picsum.photos/200/300", "https://picsum.photos/200/300"],
  );

  @override
  void initState() {
    super.initState();

    scrollController.addListener(
      () => setState(() {
        offset = scrollController.offset;
      }),
    );
  }

  @override
  void dispose() {
    super.dispose();

    scrollController.dispose();
  }

  Widget buildSaveButton(WidgetRef ref) {
    final saveEventMutationById = saveEventMutation(widget.id);
    final saveEventState = ref.watch(saveEventMutationById);
    final savedScreenState = ref.watch(savedScreenStateProvider);

    final isSaved =
        savedScreenState.hasValue &&
        savedScreenState.requireValue is SavedScreenSuccess &&
        (savedScreenState.requireValue as SavedScreenSuccess).events.any(
          (ev) => ev.id == widget.id,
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
              (tx) async => await saveEventTransaction(tx, ref, widget.id),
            ),
      icon: !isSaved ? Icons.bookmark_outline_sharp : Icons.bookmark_sharp,
    );
  }

  void handleShare(Event event) {
    SharePlus.instance.share(
      ShareParams(
        title: event.title,
        text:
            """
${event.title} • ${event.description}
---
Happening At ${event.venue.name} • ${event.venue.city.name}
            """
                .trim(),
      ),
    );
  }

  void openMap(double latitude, double longitude) {
    final uri = Uri.parse('geo:$latitude,$longitude?q=$latitude,$longitude');
    launchUrl(uri);
  }

  void handleGetTicket(Event event) {
    final intl = AppLocalizations.of(context)!;

    if (!ref.read(authRepositoryProvider).isLoggedIn()) {
      showSnackBarError(context, intl.unauthenticated_error);
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) => GetTicketSheet(event: event),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(eventProvider(widget.id));
    final tickets = ref.watch(ticketsProvider);
    final theme = Theme.of(context);
    final intl = AppLocalizations.of(context)!;

    if (query.hasError) {
      return Scaffold(body: Center(child: Text(query.error.toString())));
    }

    final event = query.isLoading && !query.hasValue ? fakeEvent : query.value!;
    final ticket = tickets.any((ticket) => ticket.eventId == event.id)
        ? tickets.firstWhere((ticket) => ticket.eventId == event.id)
        : null;

    return Skeletonizer(
      enabled: query.isLoading && !query.hasValue,
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return Opacity(
                              opacity:
                                  1 -
                                  min(offset / (constraints.maxWidth / 2), 1),
                              child: Stack(
                                alignment: .center,
                                children: [
                                  AspectRatio(
                                    aspectRatio: 1,
                                    child: PageView(
                                      onPageChanged: (page) => setState(() {
                                        currentPage = page;
                                      }),
                                      children: [
                                        for (final image in event.images)
                                          ClipRRect(
                                            clipBehavior: Clip.hardEdge,
                                            child: Transform.scale(
                                              scale:
                                                  1 +
                                                  (min(
                                                        offset /
                                                            (constraints
                                                                    .maxWidth /
                                                                2),
                                                        1,
                                                      ) *
                                                      0.1),
                                              child: CachedNetworkImage(
                                                fit: .cover,
                                                imageUrl: image,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 16,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: .circular(999),
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Row(
                                          spacing: 4,
                                          children: [
                                            for (
                                              int i = 0;
                                              i < event.images.length;
                                              i++
                                            )
                                              AnimatedContainer(
                                                width: currentPage == i
                                                    ? 16
                                                    : 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  borderRadius: .circular(999),
                                                  color: theme
                                                      .colorScheme
                                                      .surface
                                                      .withValues(
                                                        alpha: currentPage == i
                                                            ? 1
                                                            : 0.5,
                                                      ),
                                                ),
                                                duration: .new(
                                                  milliseconds: 300,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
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
                                                event.startsAt
                                                    .toDisplayFormat(),
                                              ),
                                            ),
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

                                        Text(
                                          event.category,
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(height: 1),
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
                                    intl.event_description_label,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  Text(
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
                                    intl.venue_form_section_title,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => openMap(
                                      event.venue.coordinates.$1,
                                      event.venue.coordinates.$2,
                                    ),
                                    borderRadius: .circular(8),
                                    child: VenueCard(venue: event.venue),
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
                        spacing: 8,
                        children: [
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                intl.price_label,
                                style: theme.textTheme.labelSmall,
                              ),
                              Text(
                                event.price == 0
                                    ? intl.free
                                    : "${event.price} DH",
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: .w900,
                                  height: 1,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          if (ticket != null)
                            TextButton(
                              onPressed: () => showDialog(
                                context: context,
                                barrierColor: Colors.black.withValues(
                                  alpha: 0.66,
                                ),
                                builder: (context) =>
                                    TicketPassDialog(ticket: ticket),
                              ),
                              child: Row(
                                spacing: 8,
                                children: [Text(intl.view_ticket_label)],
                              ),
                            )
                          else
                            FilledButton(
                              onPressed: () => handleGetTicket(event),
                              child: Row(
                                spacing: 8,
                                children: [Text(intl.get_ticket_label)],
                              ),
                            ),
                          AppIconButton(
                            onTap: () => launchUrl(Uri.parse(event.website)),
                            icon: Icons.open_in_new_sharp,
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
                child: AppIconButton(
                  icon: Icons.arrow_back,
                  onTap: context.pop,
                ),
              ),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: SafeArea(
                bottom: false,
                left: false,
                child: AppIconButton(
                  icon: Icons.share,
                  onTap: () => handleShare(event),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
