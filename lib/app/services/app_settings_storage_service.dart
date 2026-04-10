import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsStorageService {
  static const _themeModeKey = 'app.theme_mode';
  static const _localeKey = 'app.locale';
  static const _ownerNameKey = 'app.owner_name';
  static const _ownerEmailKey = 'app.owner_email';
  static const _biometricEnabledKey = 'app.biometric_enabled';

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  Future<ThemeMode> readThemeMode() async {
    final value = await _prefs.getString(_themeModeKey);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'system':
        return ThemeMode.system;
      case 'dark':
      default:
        return ThemeMode.dark;
    }
  }

  Future<void> writeThemeMode(ThemeMode mode) {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.system => 'system',
      ThemeMode.dark => 'dark',
    };
    return _prefs.setString(_themeModeKey, value);
  }

  Future<Locale> readLocale() async {
    final value = await _prefs.getString(_localeKey);
    if (value == 'ar') return const Locale('ar');
    return const Locale('en');
  }

  Future<void> writeLocale(Locale locale) {
    return _prefs.setString(_localeKey, locale.languageCode);
  }

  Future<String> readOwnerName() async {
    return await _prefs.getString(_ownerNameKey) ?? 'Owner';
  }

  Future<void> writeOwnerName(String value) {
    return _prefs.setString(_ownerNameKey, value);
  }

  Future<String> readOwnerEmail() async {
    return await _prefs.getString(_ownerEmailKey) ?? 'owner@example.com';
  }

  Future<void> writeOwnerEmail(String value) {
    return _prefs.setString(_ownerEmailKey, value);
  }

  Future<bool> readBiometricEnabled() async {
    return await _prefs.getBool(_biometricEnabledKey) ?? false;
  }

  Future<void> writeBiometricEnabled(bool value) {
    return _prefs.setBool(_biometricEnabledKey, value);
  }

  Future<void> resetAll() async {
    await _prefs.remove(_themeModeKey);
    await _prefs.remove(_localeKey);
    await _prefs.remove(_ownerNameKey);
    await _prefs.remove(_ownerEmailKey);
    await _prefs.remove(_biometricEnabledKey);
  }
}