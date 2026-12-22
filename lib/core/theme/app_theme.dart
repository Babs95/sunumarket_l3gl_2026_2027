
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sunumarket_l3gl_2026_2027/core/theme/app_colors.dart';

class AppTheme {
  AppTheme._();
  // ThemeData : c'est l'objet que flutter consulte pour savoir comment dessiner chaque widget par defaut
  // On le donne a MaterialApp et tous les écrans en héritent automatiquement

  // Theme clair
  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.background
    );

    return _apply(base);
  }

  // Theme sombre
  static ThemeData get darkTheme {
    final base = ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ),
    );

    return _apply(base);
  }

  // Methode privee qui part du theme de base
  static ThemeData _apply(ThemeData base){
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme);

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: base.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3
        ),
      )
    );
  }
}