import 'package:around/core/extensions/String+DateDisplayFormat.dart';
import 'package:around/features/tickets/data/tickets_provider.dart';
import 'package:around/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'ticket_pass_dialog.dart';

class TicketsScreen extends ConsumerWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tickets = ref.watch(ticketsProvider);
    final intl = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: .stretch,
                mainAxisSize: .min,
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
                    intl.my_tickets,
                    style: theme.textTheme.headlineLarge?.copyWith(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: tickets.length,
                itemBuilder: (context, index) {
                  final ticket = tickets[index];
                  return ListTile(
                    contentPadding: .symmetric(horizontal: 24),
                    onTap: () => showDialog(
                      context: context,
                      barrierColor: Colors.black.withValues(alpha: 0.66),
                      builder: (context) => TicketPassDialog(ticket: ticket),
                    ),
                    title: Text(ticket.eventTitle),
                    subtitle: Text(
                      "${ticket.venueName} \n${ticket.startsAt.toDisplayFormat()} • ${ticket.quantity} Tickets",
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
