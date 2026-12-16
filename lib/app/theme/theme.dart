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

final textTheme = TextTheme(
  headlineLarge: GoogleFonts.googleSansFlex(
    letterSpacing: 1,
    fontWeight: .w600,
  ),
  headlineMedium: GoogleFonts.googleSansFlex(
    letterSpacing: 1,
    fontWeight: .w600,
  ),
  headlineSmall: GoogleFonts.googleSansFlex(
    letterSpacing: 1,
    fontWeight: .w600,
  ),
  displayLarge: GoogleFonts.googleSansFlex(),
  displayMedium: GoogleFonts.googleSansFlex(),
  displaySmall: GoogleFonts.googleSansFlex(),
  titleLarge: GoogleFonts.googleSansFlex(),
  titleMedium: GoogleFonts.googleSansFlex(),
  titleSmall: GoogleFonts.googleSansFlex(),
  bodyLarge: GoogleFonts.inter(),
  bodyMedium: GoogleFonts.inter(),
  bodySmall: GoogleFonts.inter(),
  labelLarge: GoogleFonts.inter(fontWeight: .w500),
  labelMedium: GoogleFonts.inter(fontWeight: .w500),
  labelSmall: GoogleFonts.inter(fontWeight: .w500),
);

final defaultTheme = ThemeData(
  textTheme: textTheme,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      shadowColor: .fromARGB(0, 0, 0, 0),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
);

final lightTheme = defaultTheme.copyWith(
  colorScheme: lightColorScheme,
  inputDecorationTheme: InputDecorationTheme(
    isDense: true,

    contentPadding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 14),
    suffixIconColor: lightColorScheme.onSurface,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: BorderSide(width: 1, color: lightColorScheme.outline),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: BorderSide(width: 1, color: lightColorScheme.primary),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      shadowColor: .fromARGB(0, 0, 0, 0),
      backgroundColor: lightColorScheme.primary,
      foregroundColor: lightColorScheme.onPrimary,
      textStyle: textTheme.labelLarge!.copyWith(fontWeight: .bold),
    ),
  ),
);

final darkTheme = defaultTheme.copyWith(
  colorScheme: darkColorScheme,
  inputDecorationTheme: lightTheme.inputDecorationTheme.copyWith(
    suffixIconColor: darkColorScheme.onSurface,
    focusedBorder: lightTheme.inputDecorationTheme.focusedBorder?.copyWith(
      borderSide: lightTheme.inputDecorationTheme.focusedBorder?.borderSide
          .copyWith(color: darkColorScheme.primary),
    ),
    border: lightTheme.inputDecorationTheme.border?.copyWith(
      borderSide: lightTheme.inputDecorationTheme.border?.borderSide.copyWith(
        color: darkColorScheme.outline,
      ),
    ),
  ),
);
