import 'package:flutter/material.dart';

class AppSettingsState {
  const AppSettingsState({
    this.themeMode = ThemeMode.dark,
    this.locale = const Locale('en'),
    this.ownerName = 'Owner',
    this.ownerEmail = 'owner@example.com',
    this.biometricEnabled = false,
    this.biometricSupported = false,
    this.biometricEnrolled = false,
    this.availableBiometricLabels = const [],
    this.isLoading = true,
    this.isBusy = false,
    this.lastBiometricSuccess = false,
  });

  final ThemeMode themeMode;
  final Locale locale;
  final String ownerName;
  final String ownerEmail;

  final bool biometricEnabled;
  final bool biometricSupported;
  final bool biometricEnrolled;
  final List<String> availableBiometricLabels;

  final bool isLoading;
  final bool isBusy;
  final bool lastBiometricSuccess;

  AppSettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    String? ownerName,
    String? ownerEmail,
    bool? biometricEnabled,
    bool? biometricSupported,
    bool? biometricEnrolled,
    List<String>? availableBiometricLabels,
    bool? isLoading,
    bool? isBusy,
    bool? lastBiometricSuccess,
  }) {
    return AppSettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      ownerName: ownerName ?? this.ownerName,
      ownerEmail: ownerEmail ?? this.ownerEmail,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      biometricSupported: biometricSupported ?? this.biometricSupported,
      biometricEnrolled: biometricEnrolled ?? this.biometricEnrolled,
      availableBiometricLabels:
          availableBiometricLabels ?? this.availableBiometricLabels,
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      lastBiometricSuccess:
          lastBiometricSuccess ?? this.lastBiometricSuccess,
    );
  }
}