import 'package:around/core/widgets/logged_out_screen.dart';
import 'package:around/features/saved/application/saved_screen_state.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/event_card.dart';
import '../../../l10n/app_localizations.dart';
import '../data/save_event_mutation.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final query = ref.watch(savedScreenStateProvider);
    final intl = AppLocalizations.of(context)!;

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

    final state = query.requireValue;

    if (state is SavedScreenNotAuthenticated) {
      return LoggedOutScreen();
    }

    final events = (state as SavedScreenSuccess).events;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Container(height: 8),
                  Text(
                    intl.saved_screen_title,
                    style: theme.textTheme.headlineLarge?.copyWith(),
                  ),
                  Opacity(
                    opacity: 0.66,
                    child: Text(
                      intl.saved_screen_description,
                      style: TextStyle(fontStyle: .italic),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (_, _) => SizedBox(height: 16),
                itemCount: events.length,
                padding: EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final event = events[index];
                  final saveEventMutationById = saveEventMutation(event.id);
                  final saveEventState = ref.watch(saveEventMutationById);
                  final savedScreenState = ref.watch(savedScreenStateProvider);

                  final isSaved =
                      savedScreenState.hasValue &&
                      savedScreenState.requireValue is SavedScreenSuccess &&
                      (savedScreenState.requireValue as SavedScreenSuccess)
                          .events
                          .any((ev) => ev.id == event.id);

                  final isPending =
                      !savedScreenState.hasValue ||
                      savedScreenState.requireValue
                          is SavedScreenNotAuthenticated ||
                      saveEventState.isPending ||
                      savedScreenState.isRefreshing;

                  return EventCard(
                    event: event,
                    onTap: () => context.push("/event/${event.id}"),
                    saved: isSaved,
                    onSave: isPending
                        ? null
                        : () => saveEventMutationById.run(
                            ref,
                            (tx) async =>
                                await saveEventTransaction(tx, ref, event.id),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
