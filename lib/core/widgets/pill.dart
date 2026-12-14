import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Pill extends StatelessWidget {
  const Pill({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: theme.colorScheme.surfaceContainer,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
        child: DefaultTextStyle(
          style: theme.textTheme.labelSmall!.copyWith(),
          child: child,
        ),
      ),
    );
  }
}
