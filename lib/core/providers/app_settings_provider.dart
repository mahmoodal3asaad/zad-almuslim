import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings {
  const AppSettings({required this.themeMode, required this.textScale});

  final ThemeMode themeMode;
  final double textScale;

  AppSettings copyWith({ThemeMode? themeMode, double? textScale}) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
    );
  }
}

class AppSettingsNotifier extends Notifier<AppSettings> {
  static const _themeKey = 'theme_mode';
  static const _textScaleKey = 'text_scale';

  @override
  AppSettings build() {
    _load();
    return const AppSettings(themeMode: ThemeMode.system, textScale: 1.0);
  }

  Future<void> _load() async {
    final preferences = await SharedPreferences.getInstance();
    final themeName = preferences.getString(_themeKey);
    final textScale = preferences.getDouble(_textScaleKey) ?? 1.0;
    final themeMode = switch (themeName) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    state = AppSettings(themeMode: themeMode, textScale: textScale);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_themeKey, switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    });
  }

  Future<void> setTextScale(double value) async {
    final clamped = value.clamp(0.85, 1.30).toDouble();
    state = state.copyWith(textScale: clamped);
    final preferences = await SharedPreferences.getInstance();
    await preferences.setDouble(_textScaleKey, clamped);
  }
}

final appSettingsProvider = NotifierProvider<AppSettingsNotifier, AppSettings>(
  AppSettingsNotifier.new,
);
