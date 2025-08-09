import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samia_app/views/screens/setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // Mock SharedPreferences before each test
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  group('SettingsPage Widget Tests', () {
    testWidgets('Renders all main sections', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SettingsPage(),
          ),
        ),
      );

      expect(find.text('APP SETTINGS'), findsOneWidget);
      expect(find.text('ACCOUNT'), findsOneWidget);
      expect(find.byType(Switch), findsOneWidget);
    });

    testWidgets('Toggles dark mode and persists', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SettingsPage(),
          ),
        ),
      );

      // Initial state
      final switchWidget = tester.widget<Switch>(find.byType(Switch));
      expect(switchWidget.value, false);

      // Tap to toggle
      await tester.tap(find.byType(Switch));
      await tester.pump();

      // Verify UI change
      final updatedSwitch = tester.widget<Switch>(find.byType(Switch));
      expect(updatedSwitch.value, true);

      // Verify persistence
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool('darkMode'), true);
    });

    testWidgets('Language selection dialog works', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SettingsPage(),
          ),
        ),
      );

      // Open dialog
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();

      // Verify dialog
      expect(find.text('Select Language'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(4)); // For 4 languages

      // Select option
      await tester.tap(find.text('Swahili'));
      await tester.pumpAndSettle();

      // Verify selection
      expect(find.text('Swahili'), findsOneWidget);
    });

    testWidgets('Shows logout confirmation dialog', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SettingsPage(),
          ),
        ),
      );

      // Trigger dialog
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      // Verify dialog
      expect(find.text('Are you sure you want to logout?'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Logout'), findsOneWidget);
    });
  });
}