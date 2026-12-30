import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const emerald = Color(0xFF0B5D4A);
  static const forest = Color(0xFF123F35);
  static const ivory = Color(0xFFFFFBF2);
  static const gold = Color(0xFFC9A96E);
  static const softNeutral = Color(0xFFF4F1E8);

  static ThemeData light(double textScale) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: emerald,
      brightness: Brightness.light,
      primary: emerald,
      secondary: gold,
      surface: ivory,
    );
    return _base(colorScheme, textScale);
  }

  static ThemeData dark(double textScale) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: emerald,
      brightness: Brightness.dark,
      primary: const Color(0xFF73C5A8),
      secondary: gold,
      surface: const Color(0xFF152720),
    );
    return _base(colorScheme, textScale);
  }

  static ThemeData _base(ColorScheme scheme, double textScale) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.brightness == Brightness.dark
          ? const Color(0xFF101B17)
          : softNeutral,
      visualDensity: VisualDensity.standard,
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontSizeFactor: textScale,
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: scheme.brightness == Brightness.dark ? scheme.surface : ivory,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.35),
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: scheme.surface,
        indicatorColor: emerald.withValues(alpha: 0.14),
      ),
    );
  }
}
