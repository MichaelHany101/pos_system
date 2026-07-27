import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage { english, arabic }
enum AppFontSize { small, medium, large }

class SettingsController extends ChangeNotifier {
  SettingsController() {
    _load();
  }

  static const _themeModeKey = 'settings.themeMode';
  static const _languageKey = 'settings.language';
  static const _fontSizeKey = 'settings.fontSize';

  AppLanguage _language = AppLanguage.english;
  AppFontSize _fontSize = AppFontSize.medium;
  ThemeMode _themeMode = ThemeMode.system;
  bool _isLoaded = false;

  AppLanguage get language => _language;
  AppFontSize get fontSize => _fontSize;
  ThemeMode get themeMode => _themeMode;

  /// True once persisted settings have been read from disk. Useful if a
  /// screen wants to avoid a flash of default values, though in this app
  /// the UI simply rebuilds (via notifyListeners) once loading completes.
  bool get isLoaded => _isLoaded;

  /// Kept for any existing call sites that still check a simple bool;
  /// derived from [themeMode] rather than stored separately so light/dark/
  /// auto stays as a single source of truth.
  bool get darkTheme => _themeMode == ThemeMode.dark;

  Locale get locale => _language == AppLanguage.arabic
      ? const Locale('ar')
      : const Locale('en');

  double get textScaleFactor {
    return switch (_fontSize) {
      AppFontSize.small => 0.9,
      AppFontSize.medium => 1,
      AppFontSize.large => 1.16,
    };
  }

  String get languageLabel =>
      _language == AppLanguage.arabic ? 'Arabic' : 'English';

  String get fontSizeLabel {
    return switch (_fontSize) {
      AppFontSize.small => 'Small',
      AppFontSize.medium => 'Medium',
      AppFontSize.large => 'Large',
    };
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();

    final storedThemeMode = prefs.getString(_themeModeKey);
    if (storedThemeMode != null) {
      _themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.name == storedThemeMode,
        orElse: () => ThemeMode.system,
      );
    }

    final storedLanguage = prefs.getString(_languageKey);
    if (storedLanguage != null) {
      _language = AppLanguage.values.firstWhere(
        (lang) => lang.name == storedLanguage,
        orElse: () => AppLanguage.english,
      );
    }

    final storedFontSize = prefs.getString(_fontSizeKey);
    if (storedFontSize != null) {
      _fontSize = AppFontSize.values.firstWhere(
        (size) => size.name == storedFontSize,
        orElse: () => AppFontSize.medium,
      );
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, mode.name);
  }

  Future<void> setLanguage(AppLanguage language) async {
    _language = language;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.name);
  }

  Future<void> setFontSize(AppFontSize fontSize) async {
    _fontSize = fontSize;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_fontSizeKey, fontSize.name);
  }
}
