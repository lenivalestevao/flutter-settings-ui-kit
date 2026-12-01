import 'package:flutter/material.dart';

import '../state/settings_controller.dart';
import '../widgets/settings_widgets.dart';

/// Stores the chosen language. Connect it to your localization setup.
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context);
    final query = _query.trim().toLowerCase();
    final results = languages.entries
        .where((e) => e.value.toLowerCase().contains(query))
        .toList();

    return SettingsPage(
      title: 'Language',
      children: [
        TextField(
          onChanged: (value) => setState(() => _query = value),
          decoration: const InputDecoration(
            hintText: 'Search',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 16),
        if (results.isEmpty)
          const Center(child: Text('No language found'))
        else
          SettingsSection(
            children: [
              for (final entry in results)
                ListTile(
                  title: Text(entry.value),
                  selected: entry.key == settings.language,
                  trailing: entry.key == settings.language
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => settings.setLanguage(entry.key),
                ),
            ],
          ),
      ],
    );
  }
}
