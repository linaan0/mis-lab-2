import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/categories_screen.dart';

void main() => runApp(const RecipesApp());

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  ThemeData _theme(Brightness brightness) {
    final colors = ColorScheme.fromSeed(
        seedColor: const Color(0xFFC4452D), brightness: brightness);
    final base = ThemeData(colorScheme: colors);
    final text = GoogleFonts.nunitoSansTextTheme(base.textTheme);
    TextStyle heading(TextStyle? s) =>
        GoogleFonts.literata(textStyle: s, fontWeight: FontWeight.w700);
    return base.copyWith(
      textTheme: text.copyWith(
        headlineMedium: heading(text.headlineMedium),
        titleLarge: heading(text.titleLarge),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        scrolledUnderElevation: 0,
        titleTextStyle:
            heading(text.titleLarge).copyWith(color: colors.onSurface),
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
