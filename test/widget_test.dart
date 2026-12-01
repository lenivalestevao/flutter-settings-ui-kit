import 'package:flutter/material.dart';
import 'package:flutter_settings_ui_kit/main.dart';
import 'package:flutter_settings_ui_kit/state/settings_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SettingsController controller;

  Future<void> open(WidgetTester tester, String item) async {
    await tester.pumpWidget(SettingsKitApp(controller: controller));
    await tester.scrollUntilVisible(find.text(item), 100);
    await tester.pumpAndSettle();
    await tester.tap(find.text(item));
    await tester.pumpAndSettle();
  }

  setUp(() => controller = SettingsController());

  testWidgets('switches to the dark theme', (tester) async {
    await open(tester, 'Appearance');

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(controller.themeMode, ThemeMode.dark);
  });

  testWidgets('account deletion needs the typed word', (tester) async {
    await open(tester, 'Privacy & security');

    await tester.ensureVisible(find.text('Delete account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();

    FilledButton button() => tester.widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Delete'),
        );
    expect(button().onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'DELETE');
    await tester.pump();

    expect(button().onPressed, isNotNull);
  });
}
