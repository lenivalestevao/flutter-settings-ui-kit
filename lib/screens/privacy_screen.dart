import 'package:flutter/material.dart';

import '../state/settings_controller.dart';
import '../widgets/settings_widgets.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  Future<void> _deleteAccount(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const DeleteAccountDialog(),
    );
    if (confirmed == true && context.mounted) {
      showMessage(context, 'Connect your account deletion here');
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);

    Widget toggle(String key, String title, String subtitle) {
      return SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: settings.isOn(key),
        onChanged: (value) => settings.setPref(key, value),
      );
    }

    return SettingsPage(
      title: 'Privacy & security',
      children: [
        SettingsSection(
          title: 'Security',
          children: [
            toggle(Pref.biometrics, 'Biometric unlock', 'Face or fingerprint'),
            SettingsTile(
              icon: Icons.password_rounded,
              title: 'Change password',
              onTap: () =>
                  showMessage(context, 'Open your password flow here'),
            ),
          ],
        ),
        SettingsSection(
          title: 'Privacy',
          children: [
            toggle(Pref.privateAccount, 'Private account', 'Hide my profile'),
            toggle(Pref.analytics, 'Usage analytics', 'Help improve the app'),
          ],
        ),
        SettingsSection(
          title: 'Danger zone',
          children: [
            SettingsTile(
              icon: Icons.delete_forever_outlined,
              title: 'Delete account',
              destructive: true,
              onTap: () => _deleteAccount(context),
            ),
          ],
        ),
      ],
    );
  }
}

/// The delete button stays disabled until the user types DELETE.
class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  static const String _word = 'DELETE';
  bool _matches = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: const Text('Delete your account?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('This cannot be undone. Type DELETE to confirm.'),
          const SizedBox(height: 16),
          TextField(
            autocorrect: false,
            textCapitalization: TextCapitalization.characters,
            onChanged: (value) =>
                setState(() => _matches = value.trim() == _word),
            decoration: const InputDecoration(hintText: _word),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: _matches ? () => Navigator.pop(context, true) : null,
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
