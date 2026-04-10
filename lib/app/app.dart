import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/generated/app_localizations.dart';
import 'lock/app_lock_gate.dart';
import 'providers/app_settings_provider.dart';
import 'providers/global_sync_provider.dart';
import 'router.dart';
import 'services/current_user_profile.dart';
import 'theme/app_theme.dart';

class HandmadeBusinessApp extends ConsumerStatefulWidget {
  const HandmadeBusinessApp({super.key});

  @override
  ConsumerState<HandmadeBusinessApp> createState() =>
      _HandmadeBusinessAppState();
}

class _HandmadeBusinessAppState extends ConsumerState<HandmadeBusinessApp> {
  bool _startedSync = false;

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsProvider);

    CurrentUserProfile.setActorName(settings.ownerName);

    if (!_startedSync) {
      _startedSync = true;
      Future.microtask(() {
        if (!mounted) return;
        ref.read(globalSyncServiceProvider).start();
      });
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      initialRoute: AppRouter.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
      builder: (context, child) {
        return AppLockGate(
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
