# Flutter Settings UI Kit

A free settings UI kit for Flutter: the screens almost every app needs after login. Profile, notifications, appearance, language, privacy, account deletion and subscription. Light and dark themes, live accent color, zero third-party packages.

*Kit gratuito de telas de configurações para Flutter.*

## Screens

| Screen | What it includes |
|---|---|
| **Settings** | Profile card, grouped tiles, sign out with confirmation |
| **Edit profile** | Name, email and bio with validation |
| **Notifications** | Master switch, categories, email and quiet hours with time pickers |
| **Appearance** | System, light or dark theme and 5 accent colors |
| **Language** | Searchable list |
| **Privacy & security** | Biometrics, private account, analytics, delete account with typed confirmation |
| **Subscription** | Free, Pro and Team plans, monthly or yearly |

## Getting started

1. Clone this repository
2. Generate the platform folders (this repo ships the Dart code only):

   ```bash
   flutter create --platforms=android,ios,web .
   ```

   If it replaces any project file, restore it with `git checkout -- lib test pubspec.yaml README.md`.
3. Run:

   ```bash
   flutter pub get
   flutter test
   flutter run
   ```

## Connect it to your app

This is a UI kit: settings live in memory and several actions only show a message.

| Need | Where |
|---|---|
| Persist preferences | `SettingsController.toJson()` and `restore()` |
| Push notifications | `lib/screens/notifications_screen.dart` |
| Biometric unlock | `lib/screens/privacy_screen.dart` |
| Translations | `lib/screens/language_screen.dart` |
| Payments | `lib/screens/subscription_screen.dart` |
| Sign out and account deletion | `lib/screens/settings_screen.dart`, `privacy_screen.dart` |

Before publishing: verify purchases and account deletion on your server, follow your app store rules for subscriptions, and note that the sample prices are fictional.

## License

MIT. Free for personal and commercial projects.

Made by [Leni Junior](https://github.com/lenivalestevao). Pairs well with my [Flutter Login UI Kit](https://github.com/lenivalestevao/flutter-login-ui-kit).
