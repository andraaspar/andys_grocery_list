import 'dart:convert';
import 'dart:io';

import 'package:andys_grocery_list/app.dart';
import 'package:andys_grocery_list/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'storage/fake_storage.dart';

const uri = 'content://todo.md';

Map<String, dynamic> _arb(String language) =>
    jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
        as Map<String, dynamic>;

/// The translated texts' keys, without `@` metadata.
Set<String> _keys(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@')).toSet();

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('every text is translated to Hungarian', () {
    expect(_keys(_arb('hu')), _keys(_arb('en')));
  });

  test('the app language is the first of the phone languages it has', () {
    expect(appLocale(const [Locale('hu', 'HU')]).languageCode, 'hu');
    expect(appLocale(const [Locale('en', 'US')]).languageCode, 'en');
    expect(appLocale(const [Locale('de', 'DE')]).languageCode, 'en');
    expect(
      appLocale(const [Locale('de', 'DE'), Locale('hu', 'HU')]).languageCode,
      'hu',
    );
  });

  test('the app name follows the app language', () {
    expect(appStrings(const Locale('hu')).appName, 'Andris Bevlistája');
    expect(appStrings(const Locale('en')).appName, "Andy's Grocery List");
  });

  group('the Language setting', () {
    testWidgets('switches the app to Hungarian and back', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({'fileUri': uri});
      final storage = FakeStorage({uri: '# Groceries\n- [ ] Milk\n'});
      await tester.pumpWidget(App(storage: storage));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Same as phone (English)'), findsOneWidget);
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Magyar'));
      await tester.pumpAndSettle();

      // The settings page is in Hungarian at once.
      expect(find.text('Beállítások'), findsOneWidget);
      expect(find.text('Nyelv'), findsOneWidget);
      expect(find.text('Magyar'), findsOneWidget);

      // Back to following the phone.
      await tester.tap(find.text('Nyelv'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mint a telefonon (English)'));
      await tester.pumpAndSettle();
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Same as phone (English)'), findsOneWidget);
    });

    testWidgets('is kept, and wins over the phone language', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('hu', 'HU')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({
        'fileUri': uri,
        'language': 'en',
      });
      final storage = FakeStorage({uri: '# Groceries\n- [ ] \n'});
      await tester.pumpWidget(App(storage: storage));
      await tester.pumpAndSettle();

      expect(find.text('Something'), findsOneWidget);
      expect(find.byTooltip('Settings'), findsOneWidget);
    });

    testWidgets('ignores a language the app does not have', (tester) async {
      tester.platformDispatcher.localesTestValue = const [Locale('hu', 'HU')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({
        'fileUri': uri,
        'language': 'xx',
      });
      final storage = FakeStorage({uri: '# Bevásárlás\n- [ ] \n'});
      await tester.pumpWidget(App(storage: storage));
      await tester.pumpAndSettle();

      expect(find.text('Valami'), findsOneWidget);
    });
  });

  group('on a Hungarian phone', () {
    void setHungarian(WidgetTester tester) {
      tester.platformDispatcher.localesTestValue = const [Locale('hu', 'HU')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    }

    testWidgets('the welcome page is in Hungarian', (tester) async {
      setHungarian(tester);
      final storage = FakeStorage()..nextCreate = uri;
      await tester.pumpWidget(App(storage: storage));
      await tester.pumpAndSettle();

      expect(find.text('Andris Bevlistája'), findsOneWidget);
      await tester.tap(find.text('Új fájl létrehozása'));
      await tester.pumpAndSettle();
      expect(storage.createdName, 'bevásárlólista.md');
    });

    testWidgets('the lists are in Hungarian', (tester) async {
      setHungarian(tester);
      SharedPreferences.setMockInitialValues({'fileUri': uri});
      final storage = FakeStorage({uri: '# Bevásárlás\n- [ ] Tej\n- [ ] \n'});
      await tester.pumpWidget(App(storage: storage));
      await tester.pumpAndSettle();

      expect(find.text('Valami'), findsOneWidget);
      expect(find.byTooltip('Beállítások'), findsOneWidget);
      expect(find.text('Használat'), findsOneWidget);
      // Flutter's own texts too.
      final context = tester.element(find.byType(Scaffold).first);
      expect(MaterialLocalizations.of(context).cancelButtonLabel, 'Mégse');
    });
  });
}
