import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color primary = Color(0xFF2EC4B6);
  static const Color primaryLight = Color(0xFF7EE8D8);
  static const Color bgDark = Color(0xFF0B1F24);
  static const Color bgMid = Color(0xFF12383D);
  static const Color bgDeep = Color(0xFF0E2A2F);
  static const Color cardDark = Color(0xFF143137);
  static const Color textOnPrimary = Color(0xFF082022);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
          primary: const Color(0xFF179A8C),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F8F8),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.black.withOpacity(0.06)),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.dark,
          primary: primary,
          surface: cardDark,
        ),
        scaffoldBackgroundColor: bgDark,
        cardTheme: CardThemeData(
          color: cardDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.white.withOpacity(0.08)),
          ),
        ),
      );
}
