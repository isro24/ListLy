import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  static const _keyLocale = 'locale';
  static const _keyHideAdultContent = 'hideAdultContent';
  static const _keyAppLocked = 'appLocked';
  static const _keyPin = 'pin';
  static const _keyTheme = 'theme';

  Locale _locale = const Locale('id'); 

  bool _hideAdultContent = false;
  bool _appLocked = false;
  String? _pin;
  ThemeMode _themeMode = ThemeMode.light;

  late final SharedPreferences _prefs;

  Locale get locale => _locale;
  String get currentLanguageName {
    if (_locale.languageCode == 'id') return 'Bahasa Indonesia';
    if (_locale.languageCode == 'en') return 'English';
    return 'Unknown';
  }

  bool get hideAdultContent => _hideAdultContent;
  bool get appLocked => _appLocked;
  String? get pin => _pin;
  ThemeMode get themeMode => _themeMode;
  bool _initialized = false;
  bool get isInitialized => _initialized;

  SettingsProvider() {
    _init();
  }

  Future<void> _init() async {
    _prefs = await SharedPreferences.getInstance();
    final localeCode = _prefs.getString(_keyLocale) ?? 'id';
    _locale = Locale(localeCode);
    _hideAdultContent = _prefs.getBool(_keyHideAdultContent) ?? true;
    _appLocked = _prefs.getBool(_keyAppLocked) ?? false;
    _pin = _prefs.getString(_keyPin);

    final themeString = _prefs.getString(_keyTheme) ?? 'light';
    _themeMode = themeString == 'dark' ? ThemeMode.dark : ThemeMode.light;

    _initialized = true;
    notifyListeners();
  }

  Future<void> setLocale(String localeCode) async {
    _locale = Locale(localeCode);
    notifyListeners();
    await _prefs.setString(_keyLocale, localeCode);
  }

  Future<void> setHideAdultContent(bool hide) async {
    _hideAdultContent = hide;
    notifyListeners();
    await _prefs.setBool(_keyHideAdultContent, hide);
  }

  Future<void> setAppLocked(bool locked) async {
    _appLocked = locked;
    notifyListeners();
    await _prefs.setBool(_keyAppLocked, locked);
  }

  Future<void> setPin(String newPin) async {
    _pin = newPin;
    notifyListeners();
    await _prefs.setString(_keyPin, newPin);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _prefs.setString(_keyTheme, mode == ThemeMode.dark ? 'dark' : 'light');
    notifyListeners();
  }

  Future<void> resetSettings({bool keepPin = true}) async {
    if (keepPin) {
      final savedPin = _pin;
      await _prefs.clear();
      _pin = savedPin;
      if (savedPin != null) await _prefs.setString(_keyPin, savedPin);
    } else {
      await _prefs.clear();
      _pin = null;
    }

    _hideAdultContent = false;
    _appLocked = false;

    notifyListeners();
  }
}
