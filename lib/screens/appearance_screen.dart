import 'package:flutter/material.dart';

import '../state/settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/settings_widgets.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);

    return SettingsPage(
      title: 'Appearance',
      children: [
        SettingsSection(
          title: 'Theme',
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('System'),
                  ),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (value) =>
                    settings.setThemeMode(value.first),
              ),
            ),
          ],
        ),
        SettingsSection(
          title: 'Accent color',
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (var i = 0; i < AppTheme.accents.length; i++)
                    IconButton(
                      tooltip: AppTheme.accentNames[i],
                      onPressed: () => settings.setAccent(i),
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.accents[i],
                        foregroundColor: Colors.white,
                        fixedSize: const Size.square(48),
                      ),
                      icon: Icon(
                        settings.accentIndex == i
                            ? Icons.check_rounded
                            : null,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
