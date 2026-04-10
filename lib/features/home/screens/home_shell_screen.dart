import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/app/providers/app_sync_provider.dart';
import 'package:handmade_business_app/app/theme/theme_extensions.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/widgets/app_bottom_nav_bar.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../materials/screens/materials_screen.dart';
import '../../orders/screens/orders_screen.dart';
import '../../pricing/screens/pricing_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../templates/screens/templates_screen.dart';
import 'dashboard_home_screen.dart';

class HomeShellScreen extends ConsumerStatefulWidget {
  const HomeShellScreen({super.key});

  @override
  ConsumerState<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends ConsumerState<HomeShellScreen> {
  int _currentIndex = 0;
  bool _didTriggerStartupSync = false;

  @override
  void initState() {
    super.initState();

    if (!_didTriggerStartupSync) {
      _didTriggerStartupSync = true;

      Future.microtask(() async {
        if (!mounted) return;

        ref.read(appSyncingProvider.notifier).state = true;
        await ref.read(appSyncServiceProvider).syncAll();

        if (!mounted) return;
        ref.read(appSyncingProvider.notifier).state = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isAppSyncing = ref.watch(appSyncingProvider);

    final tabs = [
      _ShellTab(
        title: l10n.homeTitle,
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        screen: const DashboardHomeScreen(),
      ),
      _ShellTab(
        title: l10n.pricingTitle,
        icon: Icons.calculate_outlined,
        activeIcon: Icons.calculate,
        screen: const PricingScreen(),
      ),
      _ShellTab(
        title: l10n.templatesTitle,
        icon: Icons.description_outlined,
        activeIcon: Icons.description,
        screen: const TemplatesScreen(),
      ),
      _ShellTab(
        title: l10n.ordersTitle,
        icon: Icons.inventory_2_outlined,
        activeIcon: Icons.inventory_2,
        screen: const OrdersScreen(),
      ),
      _ShellTab(
        title: l10n.materialsTitle,
        icon: Icons.category_outlined,
        activeIcon: Icons.category,
        screen: const MaterialsScreen(),
      ),
      _ShellTab(
        title: l10n.settingsTitle,
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings,
        screen: const ProfileScreen(),
      ),
    ];

    final currentTab = tabs[_currentIndex];

    return AppScaffold(
      title: currentTab.title,
      actions: [
        IconButton(
          onPressed: isAppSyncing
              ? null
              : () async {
                  ref.read(appSyncingProvider.notifier).state = true;

                  try {
                    await ref.read(appSyncServiceProvider).syncAll();

                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          AppLocalizations.of(context)!.globalSyncSuccess,
                        ),
                      ),
                    );
                  } catch (_) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: context.appDanger,
                        content: Text(
                          AppLocalizations.of(context)!.globalSyncError,
                        ),
                      ),
                    );
                  } finally {
                    if (!mounted) return;
                    ref.read(appSyncingProvider.notifier).state = false;
                  }
                },
          icon: isAppSyncing
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.cloud_sync_outlined),
          tooltip: AppLocalizations.of(context)!.syncNowButton,
        ),
      ],
      bodyPadding: EdgeInsets.zero,
      body: IndexedStack(
        index: _currentIndex,
        children: tabs.map((tab) => tab.screen).toList(),
      ),
      bottomNavigationBar: AppBottomNavBar(
        items: tabs
            .map(
              (tab) => AppBottomNavItem(
                label: tab.title,
                icon: tab.icon,
                activeIcon: tab.activeIcon,
              ),
            )
            .toList(),
        currentIndex: _currentIndex,
        onTap: (index) {
          if (_currentIndex == index) return;
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}

class _ShellTab {
  const _ShellTab({
    required this.title,
    required this.icon,
    required this.activeIcon,
    required this.screen,
  });

  final String title;
  final IconData icon;
  final IconData activeIcon;
  final Widget screen;
}
