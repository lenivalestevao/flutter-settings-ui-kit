import 'package:flutter/material.dart';
import 'package:flutter_settings_ui_kit/state/settings_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('saves and restores preferences', () {
    final first = SettingsController()
      ..setThemeMode(ThemeMode.dark)
      ..setAccent(2)
      ..setLanguage('pt')
      ..setPref(Pref.analytics, true)
      ..setQuietHours(start: 60);

    final second = SettingsController()..restore(first.toJson());

    expect(second.themeMode, ThemeMode.dark);
    expect(second.accentIndex, 2);
    expect(second.language, 'pt');
    expect(second.isOn(Pref.analytics), isTrue);
    expect(second.quietStart, 60);
  });

  test('ignores invalid saved values', () {
    final settings = SettingsController()
      ..restore({
        'prefs': {Pref.push: 'yes', 'unknown': true},
        'themeMode': 'neon',
        'accent': 99,
        'language': 'xx',
        'quietStart': -5,
      });

    expect(settings.isOn(Pref.push), isTrue);
    expect(settings.isOn('unknown'), isFalse);
    expect(settings.themeMode, ThemeMode.system);
    expect(settings.accentIndex, 0);
    expect(settings.language, 'en');
    expect(settings.quietStart, 22 * 60);
  });

  test('never saves or restores the plan', () {
    final settings = SettingsController()..setPlan(Plan.pro);

    expect(settings.toJson().containsKey('plan'), isFalse);
  });

  test('rejects unknown keys', () {
    final settings = SettingsController();

    expect(() => settings.setPref('nope', true), throwsArgumentError);
    expect(() => settings.setLanguage('xx'), throwsArgumentError);
    expect(() => settings.setAccent(-1), throwsRangeError);
  });

  test('yearly billing gives two months free', () {
    expect(Plan.pro.priceCents(yearly: false), 900);
    expect(Plan.pro.priceCents(yearly: true), 9000);
  });
}
