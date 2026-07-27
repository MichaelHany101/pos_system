import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/settings_controller.dart';
import '../../l10n/generated/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionCard(
              title: l10n.settingsThemeSection,
              icon: Icons.palette_outlined,
              child: SegmentedButton<ThemeMode>(
                segments: [
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode_outlined),
                    label: Text(l10n.settingsThemeLight),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode_outlined),
                    label: Text(l10n.settingsThemeDark),
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.brightness_auto_outlined),
                    label: Text(l10n.settingsThemeAuto),
                  ),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (selection) {
                  settings.setThemeMode(selection.first);
                },
              ),
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: l10n.settingsLanguageSection,
              icon: Icons.language_outlined,
              child: SegmentedButton<AppLanguage>(
                segments: [
                  ButtonSegment(
                    value: AppLanguage.english,
                    label: Text(l10n.settingsLanguageEnglish),
                  ),
                  ButtonSegment(
                    value: AppLanguage.arabic,
                    label: Text(l10n.settingsLanguageArabic),
                  ),
                ],
                selected: {settings.language},
                onSelectionChanged: (selection) {
                  settings.setLanguage(selection.first);
                },
              ),
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: l10n.settingsFontSizeSection,
              icon: Icons.format_size_outlined,
              child: SegmentedButton<AppFontSize>(
                segments: [
                  ButtonSegment(
                    value: AppFontSize.small,
                    label: Text(l10n.settingsFontSizeSmall),
                  ),
                  ButtonSegment(
                    value: AppFontSize.medium,
                    label: Text(l10n.settingsFontSizeMedium),
                  ),
                  ButtonSegment(
                    value: AppFontSize.large,
                    label: Text(l10n.settingsFontSizeLarge),
                  ),
                ],
                selected: {settings.fontSize},
                onSelectionChanged: (selection) {
                  settings.setFontSize(selection.first);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // SegmentedButton overflows on narrow phones at default width,
            // so let it scroll horizontally instead of wrapping/clipping
            // if there isn't enough room for all segments at once.
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

extension AppLocalizationsSettingsExtensions on AppLocalizations {
  String get settingsFontSizeSection => 'Font Size';
  String get settingsFontSizeSmall => 'Small';
  String get settingsFontSizeMedium => 'Medium';
  String get settingsFontSizeLarge => 'Large';
}
