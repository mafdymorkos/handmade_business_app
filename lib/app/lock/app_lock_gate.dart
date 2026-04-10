import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/app_settings_provider.dart';
import '../providers/global_sync_provider.dart';
import '../services/biometric_service.dart';

class AppLockGate extends ConsumerStatefulWidget {
  const AppLockGate({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  ConsumerState<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends ConsumerState<AppLockGate>
    with WidgetsBindingObserver {
  bool _unlocked = false;
  bool _checking = true;
  bool _authInProgress = false;
  bool _hasUnlockedOnce = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(_checkLock);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _hasUnlockedOnce) {
      _checkLock(forceRelock: true);
    }
  }

  Future<void> _checkLock({bool forceRelock = false}) async {
    if (_authInProgress || !mounted) return;

    final settings = ref.read(appSettingsProvider);

    if (!settings.biometricEnabled) {
      if (!mounted) return;
      setState(() {
        _unlocked = true;
        _checking = false;
      });
      return;
    }

    if (forceRelock && mounted) {
      setState(() {
        _unlocked = false;
        _checking = true;
      });
    }

    _authInProgress = true;

    try {
      final result = await ref
          .read(biometricServiceProvider)
          .authenticate(reason: 'Unlock app');

      if (!mounted) return;

      setState(() {
        _unlocked = result.success;
        _checking = false;
        if (result.success) {
          _hasUnlockedOnce = true;
        }
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _unlocked = false;
        _checking = false;
      });
    } finally {
      _authInProgress = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (!_unlocked) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton.icon(
              onPressed: () => _checkLock(forceRelock: true),
              icon: const Icon(Icons.lock_open),
              label: const Text('Unlock App'),
            ),
          ),
        ),
      );
    }

    return widget.child;
  }
}
