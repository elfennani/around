import 'package:around/features/saved/application/saved_screen_state.dart';
import 'package:around/features/saved/data/saved_screen_state_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/event_card.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(savedScreenStateProvider);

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
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text("You are not signed in"),
                  FilledButton(
                    onPressed: () => context.push("/auth/login"),
                    child: Text("Sign in"),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final events = (state as SavedScreenSuccess).events;

    return Scaffold(
      appBar: AppBar(title: Text("Saved Events")),
      body: ListView.separated(
        separatorBuilder: (_, _) => SizedBox(height: 16),
        itemCount: events.length,
        padding: EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return EventCard(
            event: events[index],
            onTap: () => context.push("/event/${events[index].id}"),
          );
        },
      ),
    );
  }
}
