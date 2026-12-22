import 'package:material_ui/material_ui.dart';
import 'package:sunumarket_l3gl_2026_2027/core/theme/app_theme.dart';
import 'package:sunumarket_l3gl_2026_2027/screens/catalog/catalog_screen.dart';
import 'package:sunumarket_l3gl_2026_2027/screens/splash/splash_screen.dart';

void main() {
  runApp(const SunuMarketApp());
}

class SunuMarketApp extends StatelessWidget {
  const SunuMarketApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SunuMarket',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(
          nextScreen: CatalogScreen()
      ),
    );
  }
}
