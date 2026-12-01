import 'package:flutter/material.dart';

import 'screens/settings_screen.dart';
import 'state/settings_controller.dart';
import 'theme/app_theme.dart';

void main() => runApp(SettingsKitApp(controller: SettingsController()));

class SettingsKitApp extends StatelessWidget {
  const SettingsKitApp({super.key, required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      controller: controller,
      child: Builder(
        builder: (context) {
          final settings = SettingsScope.of(context);
          final accent = AppTheme.accents[settings.accentIndex];
          return MaterialApp(
            title: 'Settings UI Kit',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.build(accent, Brightness.light),
            darkTheme: AppTheme.build(accent, Brightness.dark),
            themeMode: settings.themeMode,
            home: const SettingsScreen(),
          );
        },
      ),
    );
  }
}
