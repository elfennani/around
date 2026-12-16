import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class FormSection extends StatelessWidget {
  const FormSection({
    super.key,
    required this.title,
    required this.description,
    required this.children,
  });

  final Widget title;
  final Widget description;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: 16,
      children: [
        Column(
          crossAxisAlignment: .stretch,
          children: [
            DefaultTextStyle(style: theme.textTheme.titleLarge!, child: title),
            DefaultTextStyle(
              style: theme.textTheme.bodySmall!.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              child: description,
            ),
          ],
        ),
        ...children,
      ],
    );
  }
}
