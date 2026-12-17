import 'package:around/shared/models/list_mode.dart';
import 'package:material_ui/material_ui.dart';

class _ListModeToggleItem extends StatelessWidget {
  const _ListModeToggleItem({
    super.key,
    required this.icon,
    this.onTap,
    this.active = true,
  });

  final Widget icon;
  final Function()? onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: .new(milliseconds: 150),
      decoration: BoxDecoration(
        color: !active
            ? theme.colorScheme.surfaceContainer
            : theme.colorScheme.surfaceContainerLowest,

        borderRadius: BorderRadius.circular(999),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: active ? 0.15 : 0),
            blurRadius: active ? 4 : 0,
            offset: Offset(0, active ? 2 : 0),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: icon,
        ),
      ),
    );
  }
}

class ListModeToggle extends StatefulWidget {
  const ListModeToggle({
    super.key,
    required this.value,
    required this.onChange,
  });

  final ListMode value;
  final Function(ListMode) onChange;

  @override
  State<ListModeToggle> createState() => _ListModeToggleState();
}

class _ListModeToggleState extends State<ListModeToggle> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Row(
          spacing: 4,
          children: [
            _ListModeToggleItem(
              icon: Icon(Icons.list, size: 16),
              active: widget.value == .list,
              onTap: () => widget.onChange(.list),
            ),
            _ListModeToggleItem(
              icon: Icon(Icons.calendar_view_day_outlined, size: 16),
              active: widget.value == .card,
              onTap: () => widget.onChange(.card),
            ),
          ],
        ),
      ),
    );
  }
}
