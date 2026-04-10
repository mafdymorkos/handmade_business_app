import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/app/services/current_user_profile.dart';

import '../models/app_settings_state.dart';
import '../services/app_settings_storage_service.dart';
import '../services/biometric_service.dart';

final appSettingsStorageProvider = Provider<AppSettingsStorageService>((ref) {
  return AppSettingsStorageService();
});

final biometricServiceProvider = Provider<BiometricService>((ref) {
  return BiometricService();
});

class AppSettingsNotifier extends StateNotifier<AppSettingsState> {
  AppSettingsNotifier(
    this._storage,
    this._biometricService,
  ) : super(const AppSettingsState()) {
    load();
  }

  final AppSettingsStorageService _storage;
  final BiometricService _biometricService;

  Future<void> load() async {
    state = state.copyWith(isLoading: true);

    final themeMode = await _storage.readThemeMode();
    final locale = await _storage.readLocale();
    final ownerName = await _storage.readOwnerName();
    CurrentUserProfile.setActorName(ownerName);
    final ownerEmail = await _storage.readOwnerEmail();
    final biometricEnabled = await _storage.readBiometricEnabled();
    final biometricSnapshot = await _biometricService.getSnapshot();

    final effectiveBiometricEnabled = biometricEnabled &&
        biometricSnapshot.isDeviceSupported &&
        biometricSnapshot.hasEnrolledBiometrics;

    if (biometricEnabled != effectiveBiometricEnabled) {
      await _storage.writeBiometricEnabled(effectiveBiometricEnabled);
    }

    state = state.copyWith(
      themeMode: themeMode,
      locale: locale,
      ownerName: ownerName,
      ownerEmail: ownerEmail,
      biometricEnabled: effectiveBiometricEnabled,
      biometricSupported: biometricSnapshot.isDeviceSupported,
      biometricEnrolled: biometricSnapshot.hasEnrolledBiometrics,
      availableBiometricLabels: biometricSnapshot.availableLabels,
      isLoading: false,
      isBusy: false,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _storage.writeThemeMode(mode);
  }

  Future<void> setLocale(Locale locale) async {
    state = state.copyWith(locale: locale);
    await _storage.writeLocale(locale);
  }

  Future<void> saveProfile({
    required String ownerName,
    required String ownerEmail,
  }) async {
    state = state.copyWith(isBusy: true);

    await _storage.writeOwnerName(ownerName);
    await _storage.writeOwnerEmail(ownerEmail);

    CurrentUserProfile.setActorName(ownerName);

    state = state.copyWith(
      ownerName: ownerName,
      ownerEmail: ownerEmail,
      isBusy: false,
    );
  }

  Future<void> refreshBiometricState() async {
    final biometricSnapshot = await _biometricService.getSnapshot();
    final effectiveBiometricEnabled = state.biometricEnabled &&
        biometricSnapshot.isDeviceSupported &&
        biometricSnapshot.hasEnrolledBiometrics;

    state = state.copyWith(
      biometricEnabled: effectiveBiometricEnabled,
      biometricSupported: biometricSnapshot.isDeviceSupported,
      biometricEnrolled: biometricSnapshot.hasEnrolledBiometrics,
      availableBiometricLabels: biometricSnapshot.availableLabels,
    );

    await _storage.writeBiometricEnabled(effectiveBiometricEnabled);
  }

  Future<bool> setBiometricEnabled(
    bool enabled, {
    required String authReason,
  }) async {
    state = state.copyWith(isBusy: true);

    final biometricSnapshot = await _biometricService.getSnapshot();

    if (!biometricSnapshot.isDeviceSupported ||
        !biometricSnapshot.hasEnrolledBiometrics) {
      state = state.copyWith(
        biometricEnabled: false,
        biometricSupported: biometricSnapshot.isDeviceSupported,
        biometricEnrolled: biometricSnapshot.hasEnrolledBiometrics,
        availableBiometricLabels: biometricSnapshot.availableLabels,
        lastBiometricSuccess: false,
        isBusy: false,
      );
      await _storage.writeBiometricEnabled(false);
      return false;
    }

    if (!enabled) {
      state = state.copyWith(
        biometricEnabled: false,
        biometricSupported: biometricSnapshot.isDeviceSupported,
        biometricEnrolled: biometricSnapshot.hasEnrolledBiometrics,
        availableBiometricLabels: biometricSnapshot.availableLabels,
        lastBiometricSuccess: true,
        isBusy: false,
      );
      await _storage.writeBiometricEnabled(false);
      return true;
    }

    final result = await _biometricService.authenticate(reason: authReason);

    state = state.copyWith(
      biometricEnabled: result.success,
      biometricSupported: biometricSnapshot.isDeviceSupported,
      biometricEnrolled: biometricSnapshot.hasEnrolledBiometrics,
      availableBiometricLabels: biometricSnapshot.availableLabels,
      lastBiometricSuccess: result.success,
      isBusy: false,
    );

    await _storage.writeBiometricEnabled(result.success);
    return result.success;
  }

  Future<bool> testBiometric({
    required String authReason,
  }) async {
    state = state.copyWith(isBusy: true);

    final result = await _biometricService.authenticate(reason: authReason);

    state = state.copyWith(
      lastBiometricSuccess: result.success,
      isBusy: false,
    );

    return result.success;
  }

  Future<void> resetAll() async {
    state = state.copyWith(isBusy: true);

    await _storage.resetAll();

    state = const AppSettingsState();
    await load();
  }
}

final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettingsState>((ref) {
  return AppSettingsNotifier(
    ref.read(appSettingsStorageProvider),
    ref.read(biometricServiceProvider),
  );
});
