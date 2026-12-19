import 'package:around/core/extensions/String+DateDisplayFormat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../application/models/ticket.dart';

class TicketPassDialog extends ConsumerWidget {
  const TicketPassDialog({super.key, required this.ticket});

  final Ticket ticket;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Material(
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          spacing: 16,
          children: [
            Container(
              width: 256,
              height: 256,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: .circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: QrImageView(data: ticket.code),
              ),
            ),

            Column(
              children: [
                Text(
                  ticket.eventTitle,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
                Text(
                  ticket.startsAt.toDisplayFormat(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
                Text(
                  ticket.venueName,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),

                Divider(
                  color: Colors.white.withValues(alpha: 0.66),
                  height: 48,
                  indent: 24,
                  endIndent: 24,
                ),
                Text(
                  ticket.code,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontFamily: "monospace",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
