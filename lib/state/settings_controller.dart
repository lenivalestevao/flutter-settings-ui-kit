import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Keys of the on/off preferences, with their default values.
class Pref {
  Pref._();

  static const String push = 'push';
  static const String messages = 'messages';
  static const String reminders = 'reminders';
  static const String emailNews = 'emailNews';
  static const String quietHours = 'quietHours';
  static const String biometrics = 'biometrics';
  static const String analytics = 'analytics';
  static const String privateAccount = 'privateAccount';

  static const Map<String, bool> defaults = {
    push: true,
    messages: true,
    reminders: true,
    emailNews: false,
    quietHours: false,
    biometrics: false,
    analytics: false,
    privateAccount: false,
  };
}

enum Plan {
  free('Free', 0, ['1 project', 'Community support']),
  pro('Pro', 900, ['Unlimited projects', 'Priority support', 'Cloud backup']),
  team('Team', 2400, ['Everything in Pro', 'Shared workspaces', 'Roles']);

  const Plan(this.label, this.monthlyCents, this.features);

  final String label;
  final int monthlyCents;
  final List<String> features;

  /// Yearly billing charges ten months, so two are free.
  int priceCents({required bool yearly}) =>
      yearly ? monthlyCents * 10 : monthlyCents;
}

const Map<String, String> languages = {
  'en': 'English',
  'pt': 'Português',
  'es': 'Español',
  'fr': 'Français',
  'de': 'Deutsch',
};

/// All settings in one place. Persist [toJson] with the storage you prefer
/// and load it back with [restore].
class SettingsController extends ChangeNotifier {
  SettingsController() {
    _applyDefaults();
  }

  final Map<String, bool> _prefs = {};
  late ThemeMode _themeMode;
  late int _accentIndex;
  late String _language;
  late String _name;
  late String _email;
  late String _bio;
  late int _quietStart;
  late int _quietEnd;
  late Plan _plan;

  ThemeMode get themeMode => _themeMode;
  int get accentIndex => _accentIndex;
  String get language => _language;
  String get name => _name;
  String get email => _email;
  String get bio => _bio;
  Plan get plan => _plan;

  /// Quiet hours, in minutes after midnight.
  int get quietStart => _quietStart;
  int get quietEnd => _quietEnd;

  bool isOn(String key) => _prefs[key] ?? false;

  void setPref(String key, bool value) {
    if (!Pref.defaults.containsKey(key)) {
      throw ArgumentError.value(key, 'key', 'unknown preference');
    }
    _prefs[key] = value;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void setAccent(int index) {
    RangeError.checkValidIndex(index, AppTheme.accents);
    _accentIndex = index;
    notifyListeners();
  }

  void setLanguage(String code) {
    if (!languages.containsKey(code)) {
      throw ArgumentError.value(code, 'code', 'unknown language');
    }
    _language = code;
    notifyListeners();
  }

  void saveProfile({
    required String name,
    required String email,
    required String bio,
  }) {
    _name = name.trim();
    _email = email.trim();
    _bio = bio.trim();
    notifyListeners();
  }

  void setQuietHours({int? start, int? end}) {
    _quietStart = start ?? _quietStart;
    _quietEnd = end ?? _quietEnd;
    notifyListeners();
  }

  void setPlan(Plan plan) {
    _plan = plan;
    notifyListeners();
  }

  void reset() {
    _applyDefaults();
    notifyListeners();
  }

  /// Preferences safe to keep on the device. The plan is left out on purpose:
  /// your server must decide what the user paid for.
  Map<String, Object> toJson() => {
        'prefs': Map<String, bool>.of(_prefs),
        'themeMode': _themeMode.name,
        'accent': _accentIndex,
        'language': _language,
        'name': _name,
        'email': _email,
        'bio': _bio,
        'quietStart': _quietStart,
        'quietEnd': _quietEnd,
      };

  /// Loads saved values. Missing or invalid entries keep their defaults.
  void restore(Map<String, Object?> json) {
    _applyDefaults();
    final prefs = json['prefs'];
    if (prefs is Map) {
      for (final key in Pref.defaults.keys) {
        final value = prefs[key];
        if (value is bool) _prefs[key] = value;
      }
    }
    final mode = json['themeMode'];
    _themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == mode,
      orElse: () => _themeMode,
    );
    final accent = json['accent'];
    if (accent is int && accent >= 0 && accent < AppTheme.accents.length) {
      _accentIndex = accent;
    }
    final language = json['language'];
    if (language is String && languages.containsKey(language)) {
      _language = language;
    }
    final name = json['name'];
    if (name is String) _name = name;
    final email = json['email'];
    if (email is String) _email = email;
    final bio = json['bio'];
    if (bio is String) _bio = bio;
    final start = json['quietStart'];
    if (start is int && start >= 0 && start < 1440) _quietStart = start;
    final end = json['quietEnd'];
    if (end is int && end >= 0 && end < 1440) _quietEnd = end;
    notifyListeners();
  }

  void _applyDefaults() {
    _prefs
      ..clear()
      ..addAll(Pref.defaults);
    _themeMode = ThemeMode.system;
    _accentIndex = 0;
    _language = 'en';
    _name = 'Alex Morgan';
    _email = 'alex@example.com';
    _bio = '';
    _quietStart = 22 * 60;
    _quietEnd = 7 * 60;
    _plan = Plan.free;
  }
}

/// Gives every screen access to the settings and rebuilds on changes.
class SettingsScope extends InheritedNotifier<SettingsController> {
  const SettingsScope({
    super.key,
    required SettingsController controller,
    required super.child,
  }) : super(notifier: controller);

  static SettingsController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    assert(scope != null, 'SettingsScope not found above this widget');
    return scope!.notifier!;
  }
}
