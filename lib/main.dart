import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/categories_screen.dart';

void main() => runApp(const RecipesApp());

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    const accent = Color(0xFFD9481F);
    final colors =
        ColorScheme.fromSeed(seedColor: accent, brightness: brightness)
            .copyWith(
      primary: dark ? const Color(0xFFFF8A65) : accent,
      surface: dark ? const Color(0xFF1C1614) : const Color(0xFFFFF9F3),
      surfaceContainerHighest:
          dark ? const Color(0xFF2E2421) : const Color(0xFFF6EBE1),
      surfaceContainerLow:
          dark ? const Color(0xFF261E1B) : const Color(0xFFFFFFFF),
      outlineVariant:
          dark ? const Color(0xFF3D302B) : const Color(0xFFEEDFD3),
    );
    final base = ThemeData(colorScheme: colors);
    final text = GoogleFonts.figtreeTextTheme(base.textTheme);
    final bold = text.titleLarge?.copyWith(fontWeight: FontWeight.w700);
    return base.copyWith(
      scaffoldBackgroundColor: colors.surface,
      textTheme: text.copyWith(
        headlineMedium:
            text.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
        titleLarge: bold,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.primary,
        scrolledUnderElevation: 0,
        titleTextStyle: bold?.copyWith(color: colors.onSurface),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Recipes',
        debugShowCheckedModeBanner: false,
        theme: _theme(Brightness.light),
        darkTheme: _theme(Brightness.dark),
        home: const CategoriesScreen(),
      );
}
