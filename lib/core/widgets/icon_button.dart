import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.enabled = true,
  });

  final IconData icon;
  final Function()? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: enabled
          ? theme.colorScheme.surfaceContainer
          : theme.colorScheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(999),
        child: Opacity(
          opacity: enabled ? 1 : 0.66,
          child: Padding(padding: const EdgeInsets.all(8.0), child: Icon(icon)),
        ),
      ),
    );
  }
}
