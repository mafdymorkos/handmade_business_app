import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers/app_settings_provider.dart';
import '../../../app/theme/app_radii.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../app/theme/theme_extensions.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_text_field.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _didInitControllers = false;
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);

    if (!_didInitControllers && !settings.isLoading) {
      _didInitControllers = true;
      _nameController.text = settings.ownerName;
      _emailController.text = settings.ownerEmail;
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.profileSectionTitle,
                style: AppTextStyles.title.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _nameController,
                label: l10n.nameLabel,
                hintText: l10n.profileNameHint,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _emailController,
                label: l10n.emailLabel,
                hintText: l10n.profileEmailHint,
              ),
              const SizedBox(height: AppSpacing.md),
              AppPrimaryButton(
                label: settings.isBusy ? l10n.savingButton : l10n.saveProfileButton,
                onPressed: settings.isBusy
                    ? null
                    : () async {
                        final name = _nameController.text.trim();
                        final email = _emailController.text.trim();

                        if (name.isEmpty && email.isEmpty && !email.contains('@')) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: context.appDanger,
                              content: Text(l10n.profileValidationMessage),
                            ),
                          );
                          return;
                        }

                        await notifier.saveProfile(
                          ownerName: name,
                          ownerEmail: email,
                        );

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.profileSavedSuccess),
                            ),
                          );
                        }
                      },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
children: [
              Text(
                l10n.preferencesSectionTitle,
                style: AppTextStyles.title.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(l10n.themeLabel, style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.sm),
              _ThemeChoiceGroup(
                value: settings.themeMode,
                onChanged: (mode) => notifier.setThemeMode(mode),
                labels: (
                  l10n.themeSystem,
                  l10n.themeLight,
                  l10n.themeDark,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(l10n.languageLabel, style: AppTextStyles.label),
              const SizedBox(height: AppSpacing.sm),
              _LanguageChoiceGroup(
                value: settings.locale.languageCode,
                onChanged: (code) => notifier.setLocale(Locale(code)),
                labels: (
                  l10n.languageEnglish,
                  l10n.languageArabic,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.biometricSectionTitle,
                style: AppTextStyles.title.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _InfoRow(
                label: l10n.biometricSupportedLabel,
                value: settings.biometricSupported
                    ? l10n.supportedLabel
                    : l10n.notSupportedLabel,
              ),
              _InfoRow(
                label: l10n.biometricEnrolledLabel,
                value: settings.biometricEnrolled
                    ? l10n.enrolledLabel
                    : l10n.notEnrolledLabel,
              ),
              _InfoRow(
                label: l10n.biometricTypesLabel,
                value: settings.availableBiometricLabels.isEmpty
                    ? l10n.noneLabel
                    : settings.availableBiometricLabels.join(', '),
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: context.appSurfaceAlt,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(color: context.appBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.enableBiometricLabel,
                            style: AppTextStyles.title.copyWith(
                              color: context.appTextPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            l10n.enableBiometricSubtitle,
                            style: AppTextStyles.subtitle.copyWith(
                              color: context.appTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: settings.biometricEnabled,
                      onChanged: settings.isBusy
                          ? null
                          : (value) async {
                              final success = await notifier.setBiometricEnabled(
                                value,
                                authReason: l10n.biometricEnableReason,
);

                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor:
                                      success ? null : context.appDanger,
                                  content: Text(
                                    success
                                        ? (value
                                            ? l10n.biometricEnabledSuccess
                                            : l10n.biometricDisabledSuccess)
                                        : l10n.biometricEnableFailed,
                                  ),
                                ),
                              );
                            },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: settings.isBusy
                          ? null
                          : () async {
                              await notifier.refreshBiometricState();
                            },
                      icon: const Icon(Icons.refresh),
                      label: Text(l10n.refreshBiometricButton),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppPrimaryButton(
                      label: settings.isBusy
                          ? l10n.savingButton
                          : l10n.testBiometricButton,
                      onPressed: settings.isBusy
                          ? null
                          : () async {
                              final success = await notifier.testBiometric(
                                authReason: l10n.biometricTestReason,
                              );

                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor:
                                      success ? null : context.appDanger,
                                  content: Text(
                                    success
                                        ? l10n.biometricTestSuccess
                                        : l10n.biometricTestFailed,
                                  ),
                                ),
                              );
                            },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appDataSectionTitle,
                style: AppTextStyles.title.copyWith(
                  color: context.appTextPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.appDataSectionSubtitle,
                style: AppTextStyles.subtitle.copyWith(
                  color: context.appTextSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                onPressed: settings.isBusy
                    ? null
                    : () async {
                        final confirmed = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) => AlertDialog(
                                backgroundColor: context.appSurface,
                                title: Text(l10n.resetSettingsTitle),
                                content: Text(l10n.resetSettingsMessage),
                                actions: [
TextButton(
                                    onPressed: () =>
                                        Navigator.pop(dialogContext, false),
                                    child: Text(l10n.cancelButton),
                                  ),
                                  FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(dialogContext, true),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: context.appDanger,
                                    ),
                                    child: Text(l10n.resetButton),
                                  ),
                                ],
                              ),
                            ) ??
                            false;

                        if (!confirmed) return;

                        await notifier.resetAll();

                        _didInitControllers = false;

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.resetSettingsSuccess),
                            ),
                          );
                        }
                      },
                icon: const Icon(Icons.restart_alt),
                label: Text(l10n.resetSettingsButton),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ThemeChoiceGroup extends StatelessWidget {
  const _ThemeChoiceGroup({
    required this.value,
    required this.onChanged,
    required this.labels,
  });

  final ThemeMode value;
  final ValueChanged<ThemeMode> onChanged;
  final (String, String, String) labels;

  @override
  Widget build(BuildContext context) {
    final items = [
      (ThemeMode.system, labels.$1),
      (ThemeMode.light, labels.$2),
      (ThemeMode.dark, labels.$3),
    ];

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: items.map((item) {
        final selected = value == item.$1;
        return _ChoiceChipButton(
          label: item.$2,
          selected: selected,
          onTap: () => onChanged(item.$1),
        );
      }).toList(),
    );
  }
}

class _LanguageChoiceGroup extends StatelessWidget {
  const _LanguageChoiceGroup({
    required this.value,
    required this.onChanged,
    required this.labels,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final (String, String) labels;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('en', labels.$1),
      ('ar', labels.$2),
    ];

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: items.map((item) {
        final selected = value == item.$1;
        return _ChoiceChipButton(
          label: item.$2,
          selected: selected,
          onTap: () => onChanged(item.$1),
        );
      }).toList(),
    );
  }
}

class _ChoiceChipButton extends StatelessWidget {
  const _ChoiceChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? context.appPrimary : context.appSurfaceAlt,
      borderRadius: BorderRadius.circular(AppRadii.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.pill),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            border: Border.all(
              color: selected ? context.appPrimary : context.appBorder,
            ),
          ),
          child: Text(
            label,
            style: AppTextStyles.label.
copyWith(
              color: selected ? Colors.white : context.appTextPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.subtitle.copyWith(
                color: context.appTextSecondary,
              ),
            ),
          ),
          Text(
            value,
            style: AppTextStyles.body.copyWith(
              color: context.appTextPrimary,
            ),
          ),
        ],
      ),
    );
  }
}