import 'package:around/core/widgets/icon_button.dart';
import 'package:around/features/events/application/models/event.dart';
import 'package:around/features/tickets/data/book_ticket_mutation.dart';
import 'package:around/features/tickets/data/tickets_provider.dart';
import 'package:around/l10n/app_localizations.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class GetTicketSheet extends ConsumerStatefulWidget {
  const GetTicketSheet({super.key, required this.event});

  final Event event;

  @override
  ConsumerState<GetTicketSheet> createState() => _GetTicketSheetState();
}

class _GetTicketSheetState extends ConsumerState<GetTicketSheet> {
  int tickets = 1;
  String? selectedMethod;
  late final Mutation<dynamic> mutation;

  @override
  void initState() {
    super.initState();
    mutation = bookTicketMutation(widget.event.id);
  }

  void handleCheckout(BuildContext context) async {
    mutation.run(ref, (tx) async {
      await tx.get(ticketsProvider.notifier).bookTicket(widget.event, tickets);

      if (context.mounted) {
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final intl = AppLocalizations.of(context)!;
    final state = ref.watch(mutation);

    return SafeArea(
      top: false,
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 24),
          child: Column(
            spacing: 16,
            crossAxisAlignment: .stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: .stretch,
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  Text(
                    intl.buy_tickets,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  Divider(
                    color: Theme.of(context).colorScheme.outline
                        .withValues(alpha: 0.5),
                  ),
                ],
              ),

              Row(
                children: [
                  AppIconButton(
                    icon: Icons.exposure_minus_1,
                    onTap: tickets == 1
                        ? null
                        : () => setState(() {
                      tickets--;
                      if (tickets < 1) {
                        tickets = 1;
                      }
                    }),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: .center,
                      spacing: 8,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 150),
                          child: Text(
                            tickets.toString(),
                            key: ValueKey(tickets),
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: .w900,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        Text(
                          intl.ticket_counter_label,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: .w900,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppIconButton(
                    icon: Icons.plus_one,
                    onTap: () {
                      setState(() {
                        tickets++;
                      });
                    },
                  ),
                ],
              ),

              SizedBox(),

              if (widget.event.price != 0)
                Column(
                  spacing: 8,
                  crossAxisAlignment: .stretch,
                  children: [
                    Text(
                      intl.payment_method_label,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    for (final method in [("Visa", 4242), ("MasterCard", 8642)])
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: .circular(12),
                          border: .all(
                            color: selectedMethod == method.$1
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant,
                            width: 1,
                          ),
                        ),
                        child: Material(
                          color: selectedMethod == method.$1
                              ? theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.5,
                          )
                              : null,
                          borderRadius: .circular(12),
                          child: InkWell(
                            onTap: () => setState(() {
                              selectedMethod = method.$1;
                            }),
                            borderRadius: .circular(12),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 8.0,
                              ),
                              child: Row(
                                spacing: 8,
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface,
                                      borderRadius: .circular(4),
                                    ),
                                    alignment: .center,
                                    child: Icon(
                                      Icons.credit_card,
                                      color: theme.primaryColor,
                                      size: 32,
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: .stretch,
                                      children: [
                                        Text(
                                          method.$1,
                                          style: TextStyle(
                                            fontWeight: .w600,
                                            height: 1,
                                          ),
                                        ),
                                        Text(
                                          "•••• •••• •••• ${method.$2}",
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                            height: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  if (selectedMethod == method.$1)
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.check_sharp,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

              Row(
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: .center,
                children: [
                  Column(
                    crossAxisAlignment: .start,
                    spacing: 4,
                    children: [
                      Text(
                        intl.price_label,
                        style: theme.textTheme.labelSmall?.copyWith(height: 1),
                      ),
                      Text(
                        widget.event.price == 0
                            ? intl.free
                            : "${widget.event.price * tickets} DH",
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: .w900,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      style: ButtonStyle(),
                      onPressed:
                      ((widget.event.price != 0 &&
                          selectedMethod == null) ||
                          state is MutationPending)
                          ? null
                          : () => handleCheckout(context),
                      child: Row(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .center,
                        spacing: 8,
                        children: [
                          state is MutationPending
                              ? SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(),
                          )
                              : Icon(Icons.check, size: 16),
                          Text(
                            intl.checkout_button_label,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 14,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        ],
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