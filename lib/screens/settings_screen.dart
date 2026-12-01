import 'package:flutter/material.dart';

import '../state/settings_controller.dart';
import '../widgets/settings_widgets.dart';
import 'appearance_screen.dart';
import 'language_screen.dart';
import 'notifications_screen.dart';
import 'privacy_screen.dart';
import 'profile_screen.dart';
import 'subscription_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    final confirmed = await confirmAction(
      context,
      title: 'Sign out?',
      message: 'You will need to sign in again.',
      confirmLabel: 'Sign out',
    );
    if (confirmed && context.mounted) {
      showMessage(context, 'Connect your sign-out here');
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);
    final initial = settings.name.isEmpty ? '?' : settings.name[0];

    return SettingsPage(
      title: 'Settings',
      children: [
        SettingsSection(
          children: [
            ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                radius: 28,
                child: Text(initial.toUpperCase()),
              ),
              title: Text(
                settings.name,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text(settings.email),
              trailing: const Icon(Icons.edit_outlined),
              onTap: () => openScreen(context, const ProfileScreen()),
            ),
          ],
        ),
        SettingsSection(
          title: 'Preferences',
          children: [
            SettingsTile(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              subtitle: settings.isOn(Pref.push) ? 'On' : 'Off',
              onTap: () => openScreen(context, const NotificationsScreen()),
            ),
            SettingsTile(
              icon: Icons.palette_outlined,
              title: 'Appearance',
              onTap: () => openScreen(context, const AppearanceScreen()),
            ),
            SettingsTile(
              icon: Icons.language_rounded,
              title: 'Language',
              subtitle: languages[settings.language],
              onTap: () => openScreen(context, const LanguageScreen()),
            ),
          ],
        ),
        SettingsSection(
          title: 'Account',
          children: [
            SettingsTile(
              icon: Icons.workspace_premium_outlined,
              title: 'Subscription',
              subtitle: '${settings.plan.label} plan',
              onTap: () => openScreen(context, const SubscriptionScreen()),
            ),
            SettingsTile(
              icon: Icons.shield_outlined,
              title: 'Privacy & security',
              onTap: () => openScreen(context, const PrivacyScreen()),
            ),
            SettingsTile(
              icon: Icons.logout_rounded,
              title: 'Sign out',
              destructive: true,
              onTap: () => _signOut(context),
            ),
          ],
        ),
        const Center(child: Text('Version 1.0.0')),
      ],
    );
  }
}
