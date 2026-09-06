import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orqis/core/errors/async_state.dart';
import 'package:orqis/core/errors/failures.dart';
import 'package:orqis/core/errors/result.dart';
import 'package:orqis/core/locale/app_strings.dart';
import 'package:orqis/core/locale/locale_controller.dart';
import 'package:orqis/core/theme/app_spacing.dart';
import 'package:orqis/features/settings/models/user_settings.dart';
import 'package:orqis/features/settings/repositories/mock_settings_repository.dart';
import 'package:orqis/features/settings/repositories/settings_repository.dart';

class SettingsScreen extends StatefulWidget {
  final SettingsRepository? repository;

  const SettingsScreen({super.key, this.repository});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final SettingsRepository _repository;

  AsyncState<UserSettings> _state = const AsyncLoading();

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? MockSettingsRepository();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    setState(() => _state = const AsyncLoading());

    final Result<UserSettings> result = await _repository.getUserSettings();

    if (!mounted) return;

    setState(() {
      _state = result.fold(
        (failure) => AsyncError(failure),
        (settings) => AsyncSuccess(settings),
      );
    });
  }

  Future<void> _updateSettings(UserSettings settings) async {
    await _repository.updateUserSettings(settings);
    if (!mounted) return;
    setState(() => _state = AsyncSuccess(settings));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s.profile), centerTitle: true),
      body: _state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const _LoadingView(),
        success: (settings) => _SettingsContent(
          settings: settings,
          onSettingsChanged: _updateSettings,
        ),
        empty: () => const SizedBox.shrink(),
        error: (failure) =>
            _ErrorView(failure: failure, onRetry: _loadSettings),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Loading State
// ---------------------------------------------------------------------------

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(semanticsLabel: 'Loading settings'),
    );
  }
}

// ---------------------------------------------------------------------------
// Error State
// ---------------------------------------------------------------------------

class _ErrorView extends StatelessWidget {
  final Failure failure;
  final VoidCallback onRetry;

  const _ErrorView({required this.failure, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = AppStrings.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 80,
              color: colorScheme.error,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(s.couldNotLoadSettings, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(
              s.settingsLoadError,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(s.retry),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Settings Content — success state
// ---------------------------------------------------------------------------

class _SettingsContent extends StatelessWidget {
  final UserSettings settings;
  final ValueChanged<UserSettings> onSettingsChanged;

  const _SettingsContent({
    required this.settings,
    required this.onSettingsChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(
        left: AppSpacing.md,
        right: AppSpacing.md,
        top: AppSpacing.lg,
        bottom: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Profile Header
          const _ProfileHeader(),
          const SizedBox(height: AppSpacing.lg),

          // General Settings Group
          _SettingsGroup(
            children: [
              _SettingsTile(
                icon: Icons.person_outline_rounded,
                label: s.personalInformation,
                onTap: () {
                  context.push('/profile/personal-info');
                },
              ),
              _SettingsTile(
                icon: Icons.language_rounded,
                label: s.language,
                trailing: Text(
                  settings.language,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  _showLanguageDialog(context);
                },
              ),
              _SettingsTile(
                icon: Icons.shield_outlined,
                label: s.privacySecurity,
                onTap: () {
                  context.push('/profile/privacy');
                },
              ),
              _SettingsTile(
                icon: Icons.badge_outlined,
                label: s.abhaId,
                trailing: _AbhaConnectedChip(),
                isLast: true,
                onTap: () {
                  context.push('/profile/abha-id');
                },
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          // Notifications Group
          _SettingsGroup(
            children: [
              _SwitchTile(
                icon: Icons.notifications_outlined,
                label: s.notifications,
                value: settings.notificationsEnabled,
                onChanged: (val) {
                  onSettingsChanged(
                    settings.copyWith(notificationsEnabled: val),
                  );
                },
                isLast: true,
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          // App Version
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              'ORQIS v1.0.0 (Build 1)',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          // Log Out
          const _LogOutButton(),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final s = AppStrings.of(context);
    // Only English and Hindi are supported
    final languages = [
      ('English', const Locale('en')),
      ('हिन्दी (Hindi)', const Locale('hi')),
    ];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final localeCtrl = LocaleScope.maybeOf(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.selectLanguage,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                ...languages.map((entry) {
                  final (label, locale) = entry;
                  final currentLocale = localeCtrl?.value ?? const Locale('en');
                  final isSelected = currentLocale.languageCode == locale.languageCode;
                  return ListTile(
                    title: Text(label),
                    trailing: isSelected
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () {
                      localeCtrl?.value = locale;
                      onSettingsChanged(
                        settings.copyWith(language: label.split(' ').first),
                      );
                      Navigator.of(ctx).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Profile Header
// ---------------------------------------------------------------------------

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        // Avatar
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colorScheme.secondaryContainer,
            border: Border.all(color: colorScheme.outlineVariant, width: 2),
          ),
          child: Icon(
            Icons.person_rounded,
            size: 48,
            color: colorScheme.onSecondaryContainer,
            semanticLabel: 'Profile picture',
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Alex Sharma',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.of(context).patient,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Settings Group Card
// ---------------------------------------------------------------------------

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;

  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

// ---------------------------------------------------------------------------
// Settings Tile (navigation row)
// ---------------------------------------------------------------------------

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isLast;

  const _SettingsTile({
    required this.icon,
    required this.label,
    this.trailing,
    this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: isLast
          ? const BorderRadius.vertical(bottom: Radius.circular(16))
          : BorderRadius.zero,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                ),
        ),
        child: Row(
          children: [
            Icon(icon, color: colorScheme.primary, semanticLabel: label),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.sm),
              trailing!,
            ],
            const SizedBox(width: AppSpacing.sm),
            Icon(
              Icons.chevron_right_rounded,
              color: colorScheme.outlineVariant,
              semanticLabel: 'Navigate to $label',
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Switch Tile
// ---------------------------------------------------------------------------

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isLast;

  const _SwitchTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
      ),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary, semanticLabel: label),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ABHA Connected Chip
// ---------------------------------------------------------------------------

class _AbhaConnectedChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            AppStrings.of(context).connected,
            style: TextStyle(
              color: colorScheme.primary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Log Out Button
// ---------------------------------------------------------------------------

class _LogOutButton extends StatelessWidget {
  const _LogOutButton();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = AppStrings.of(context);

    return FilledButton.icon(
      onPressed: () {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(s.logOutConfirmTitle),
            content: Text(s.logOutConfirmBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(s.cancel),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(s.loggedOutSuccess)),
                  );
                  context.go('/welcome');
                },
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.error,
                ),
                child: Text(s.logOut),
              ),
            ],
          ),
        );
      },
      icon: const Icon(Icons.logout_rounded),
      label: Text(s.logOut),
      style: FilledButton.styleFrom(
        backgroundColor: colorScheme.errorContainer,
        foregroundColor: colorScheme.onErrorContainer,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
