import 'package:material_ui/material_ui.dart';

void showSnackBarError(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      showCloseIcon: true,
      content: Row(
        spacing: 16,
        crossAxisAlignment: .center,
        children: [
          Icon(
            Icons.error_outline_sharp,
            size: 16,
            color: Theme.of(context).colorScheme.surface,
          ),
          Expanded(child: Text(message)),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      duration: const Duration(seconds: 2),
    ),
  );
}
