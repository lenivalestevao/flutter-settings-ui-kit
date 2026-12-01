import 'package:flutter/material.dart';

import '../state/settings_controller.dart';
import '../widgets/settings_widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  Future<void> _pickTime(
    BuildContext context,
    SettingsController settings, {
    required bool isStart,
  }) async {
    final minutes = isStart ? settings.quietStart : settings.quietEnd;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    );
    if (picked == null) return;
    final value = picked.hour * 60 + picked.minute;
    settings.setQuietHours(
      start: isStart ? value : null,
      end: isStart ? null : value,
    );
  }

  String _label(BuildContext context, int minutes) =>
      TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);
    final push = settings.isOn(Pref.push);

    Widget toggle(
      String key,
      String title,
      String subtitle, {
      bool enabled = true,
    }) {
      return SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: settings.isOn(key),
        onChanged:
            enabled ? (value) => settings.setPref(key, value) : null,
      );
    }

    return SettingsPage(
      title: 'Notifications',
      children: [
        SettingsSection(
          title: 'Push',
          children: [
            toggle(Pref.push, 'Push notifications', 'Allow alerts'),
            toggle(Pref.messages, 'Messages', 'New messages', enabled: push),
            toggle(Pref.reminders, 'Reminders', 'Upcoming items',
                enabled: push),
          ],
        ),
        SettingsSection(
          title: 'Email',
          children: [
            toggle(Pref.emailNews, 'News and offers', 'At most once a week'),
          ],
        ),
        SettingsSection(
          title: 'Quiet hours',
          children: [
            toggle(Pref.quietHours, 'Do not disturb', 'Silence at night'),
            if (settings.isOn(Pref.quietHours)) ...[
              SettingsTile(
                icon: Icons.bedtime_outlined,
                title: 'From',
                subtitle: _label(context, settings.quietStart),
                onTap: () => _pickTime(context, settings, isStart: true),
              ),
              SettingsTile(
                icon: Icons.wb_sunny_outlined,
                title: 'To',
                subtitle: _label(context, settings.quietEnd),
                onTap: () => _pickTime(context, settings, isStart: false),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
