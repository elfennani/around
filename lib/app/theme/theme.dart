import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'colors.dart';

final lightColorScheme = ColorScheme.fromSeed(
  seedColor: primaryLight,
  brightness: .light,
  primary: primaryLight,
  onPrimary: onPrimaryLight,
  surface: backgroundLight,
  onSurface: onBackgroundLight,
  surfaceContainer: surfaceLight,
  onSurfaceVariant: onSurfaceLight,
  outline: outlineLight,
  primaryContainer: primaryContainerLight,
  onPrimaryContainer: onPrimaryContainerLight,
);

final darkColorScheme = ColorScheme.fromSeed(
  seedColor: primaryDark,
  brightness: .dark,
  primary: primaryDark,
  onPrimary: onPrimaryDark,
  surface: backgroundDark,
  onSurface: onBackgroundDark,
  surfaceContainer: surfaceDark,
  onSurfaceVariant: onSurfaceDark,
  outline: outlineDark,
  primaryContainer: primaryContainerDark,
  onPrimaryContainer: onPrimaryContainerDark,
);

TextTheme buildTextTheme(ColorScheme colorScheme) =>
    TextTheme(
      headlineLarge: GoogleFonts.googleSansFlex(
        letterSpacing: 1,
        fontWeight: .w600,
        color: colorScheme.onSurface,
      ),
      headlineMedium: GoogleFonts.googleSansFlex(
        letterSpacing: 1,
        fontWeight: .w600,
        color: colorScheme.onSurface,
      ),
      headlineSmall: GoogleFonts.googleSansFlex(
        letterSpacing: 1,
        fontWeight: .w600,
        color: colorScheme.onSurface,
      ),
      displayLarge: GoogleFonts.googleSansFlex(color: colorScheme.onSurface),
      displayMedium: GoogleFonts.googleSansFlex(color: colorScheme.onSurface),
      displaySmall: GoogleFonts.googleSansFlex(color: colorScheme.onSurface),
      titleLarge: GoogleFonts.googleSansFlex(color: colorScheme.onSurface),
      titleMedium: GoogleFonts.googleSansFlex(color: colorScheme.onSurface),
      titleSmall: GoogleFonts.googleSansFlex(color: colorScheme.onSurface),
      bodyLarge: GoogleFonts.inter(color: colorScheme.onSurface),
      bodyMedium: GoogleFonts.inter(color: colorScheme.onSurface),
      bodySmall: GoogleFonts.inter(color: colorScheme.onSurface),
      labelLarge: GoogleFonts.inter(
        fontWeight: .w500,
        color: colorScheme.onSurface,
      ),
      labelMedium: GoogleFonts.inter(
        fontWeight: .w500,
        color: colorScheme.onSurface,
      ),
      labelSmall: GoogleFonts.inter(
        fontWeight: .w500,
        color: colorScheme.onSurface,
      ),
    );

// final defaultTheme = ThemeData(
//   elevatedButtonTheme: ElevatedButtonThemeData(
//     style: ElevatedButton.styleFrom(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       shadowColor: .fromARGB(0, 0, 0, 0),
//     ),
//   ),
//   textButtonTheme: TextButtonThemeData(
//     style: ElevatedButton.styleFrom(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     ),
//   ),
// );

ThemeData buildTheme(bool isDark) {
  final colorScheme = isDark ? darkColorScheme : lightColorScheme;
  final textTheme = buildTextTheme(colorScheme);

  return ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surface,
    textTheme: textTheme,
    iconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      indicatorColor: colorScheme.secondaryContainer,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: colorScheme.onSecondaryContainer);
        }
        return IconThemeData(color: colorScheme.onSurfaceVariant);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        return TextStyle(
          color: states.contains(WidgetState.selected)
              ? colorScheme.onSurface
              : colorScheme.onSurfaceVariant,
        );
      }),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,

      contentPadding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 14),
      suffixIconColor: colorScheme.onSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(width: 1, color: colorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(width: 1, color: colorScheme.primary),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        shadowColor: .fromARGB(0, 0, 0, 0),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        textStyle: textTheme.labelLarge!.copyWith(fontWeight: .bold),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}

final lightTheme = buildTheme(false);
final darkTheme = buildTheme(true);
