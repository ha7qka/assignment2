// Renders the app and saves README screenshots into ../screenshots:
// light theme, dark theme, and the form showing validation errors.
// Run: flutter test test/screenshots_test.dart --update-goldens
import 'dart:io';

import 'package:assignment2/main.dart';
import 'package:assignment2/screens/home_screen.dart';
import 'package:assignment2/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const phone = Size(390, 844);
const tallPhone = Size(390, 1300);

Future<ByteData> _bytes(File f) async =>
    ByteData.view(Uint8List.fromList(await f.readAsBytes()).buffer);

Future<void> loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'] ??
      '${Platform.environment['USERPROFILE']}\\flutter';
  final dir = Directory('$root/bin/cache/artifacts/material_fonts');
  if (dir.existsSync()) {
    final roboto = FontLoader('Roboto');
    final icons = FontLoader('MaterialIcons');
    for (final f in dir.listSync().whereType<File>()) {
      final name = f.uri.pathSegments.last.toLowerCase();
      if (name.startsWith('roboto-')) roboto.addFont(_bytes(f));
      if (name.startsWith('materialicons')) icons.addFont(_bytes(f));
    }
    await roboto.load();
    await icons.load();
  }
  final poppins = FontLoader('Poppins');
  for (final name in ['Poppins-Regular.ttf', 'Poppins-Bold.ttf']) {
    final f = File('assets/fonts/$name');
    if (f.existsSync()) poppins.addFont(_bytes(f));
  }
  await poppins.load();
}

Future<void> openApp(WidgetTester tester, Size size, ThemeMode mode) async {
  themeNotifier.value = mode;
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await tester.runAsync(() async {
    final ctx = tester.element(find.byType(HomeTabs));
    await precacheImage(const AssetImage('assets/avatar.png'), ctx);
  });
  await tester.pumpAndSettle();
}

Future<void> save(String name) => expectLater(
    find.byType(MaterialApp), matchesGoldenFile('../screenshots/$name.png'));

void main() {
  setUpAll(loadFonts);

  testWidgets('light theme', (t) async {
    await openApp(t, phone, ThemeMode.light);
    await save('light');
  });

  testWidgets('dark theme', (t) async {
    await openApp(t, phone, ThemeMode.dark);
    await save('dark');
  });

  testWidgets('dark catalog', (t) async {
    await openApp(t, phone, ThemeMode.dark);
    await t.tap(find.byIcon(Icons.store));
    await t.pumpAndSettle();
    await save('dark_catalog');
  });

  testWidgets('theme toggle switches light to dark', (t) async {
    await openApp(t, phone, ThemeMode.light);
    await t.tap(find.byIcon(Icons.dark_mode).first);
    await t.pumpAndSettle();
    expect(themeNotifier.value, ThemeMode.dark);
  });

  testWidgets('form validation errors', (t) async {
    await openApp(t, tallPhone, ThemeMode.light);
    await t.tap(find.byIcon(Icons.app_registration));
    await t.pumpAndSettle();
    await t.ensureVisible(find.text('Submit'));
    await t.tap(find.text('Submit'));
    await t.pumpAndSettle();
    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Please select a major'), findsOneWidget);
    expect(find.text('You must accept the terms'), findsOneWidget);
    await save('validation');
  });

  testWidgets('valid form shows dialog', (t) async {
    await openApp(t, tallPhone, ThemeMode.light);
    await t.tap(find.byIcon(Icons.app_registration));
    await t.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await t.enterText(fields.at(0), 'Hussain');
    await t.enterText(fields.at(1), 'hussain@example.com');
    await t.enterText(fields.at(2), 'password123');
    await t.enterText(fields.at(3), '05ab12345678');
    await t.pump();
    // Letters are filtered out and length is capped at 10 digits.
    expect(find.text('0512345678'), findsOneWidget);
    await t.tap(find.byType(DropdownButtonFormField<String>));
    await t.pumpAndSettle();
    await t.tap(find.text('Computer Science').last);
    await t.pumpAndSettle();
    await t.tap(find.byType(Checkbox));
    await t.pump();
    await t.tap(find.text('Submit'));
    await t.pumpAndSettle();
    expect(find.text('Summary'), findsOneWidget);
    await save('success_dialog');
  });
}
