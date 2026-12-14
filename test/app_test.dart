import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:luna/app.dart';
import 'package:luna/content.dart';
import 'package:luna/model.dart';
import 'package:luna/moon.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Model> makeModel(DateTime now) async {
  SharedPreferences.setMockInitialValues({'language': 'en'});
  return Model(await SharedPreferences.getInstance(), Directory.systemTemp.createTempSync(), clock: () => now);
}

void main() {
  setUpAll(() => initializeDateFormatting());

  test('known new and full moons', () {
    // Published times: full moon 3 January 2026 10:03 UTC, new moon 18 January 2026 19:52 UTC.
    expect(Moon.at(DateTime.utc(2026, 1, 3, 10, 3)).illumination, greaterThan(0.99));
    expect(Moon.at(DateTime.utc(2026, 1, 18, 19, 52)).illumination, lessThan(0.01));
    final next = Moon.next(180, DateTime.utc(2025, 12, 20));
    expect(next.difference(DateTime.utc(2026, 1, 3, 10, 3)).inHours.abs(), lessThan(8));
  });

  test('one card a day, no repeat within a round of the deck', () async {
    var day = DateTime.utc(2026, 1, 1);
    SharedPreferences.setMockInitialValues({});
    final model = Model(await SharedPreferences.getInstance(), Directory.systemTemp, clock: () => day);
    final start = (day.millisecondsSinceEpoch ~/ 86400000 ~/ cards.length + 1) * cards.length;
    day = DateTime.fromMillisecondsSinceEpoch(start * 86400000, isUtc: true);
    final seen = <int>{};
    for (var i = 0; i < cards.length; i++) {
      final first = await model.draw();
      expect((await model.draw()).card, first.card);
      seen.add(first.card);
      day = day.add(const Duration(days: 1));
    }
    expect(seen.length, cards.length);
  });

  test('month summary and deleting everything', () async {
    final model = await makeModel(DateTime(2026, 12, 14, 12));
    await model.update((d) => d.mood = 4);
    final photo = File('${model.folder.path}/source.jpg')..writeAsBytesSync([1, 2, 3]);
    await model.addCup([0, 1], source: photo);
    await model.addCup([0]);
    expect(model.usualMood, 4);
    expect(model.returningSymbols.map((e) => e.key), [0]);
    final stored = model.photo(model.cups.last);
    expect(stored.existsSync(), isTrue);
    await model.deleteAll();
    expect(stored.existsSync(), isFalse);
    expect(model.days, isEmpty);
  });

  testWidgets('every tab opens and a card can be drawn', (tester) async {
    tester.view.physicalSize = const Size(1179, 2556);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final model = await makeModel(DateTime(2026, 12, 14, 12));
    await tester.pumpWidget(LunaApp(model));
    await tester.tap(find.text('Draw today\'s card'));
    await tester.pumpAndSettle();
    expect(find.text('Today\'s intention'), findsOneWidget);
    for (final tab in ['Cup', 'Moon', 'Journal']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
