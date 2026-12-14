import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'content.dart';
import 'strings.dart';

/// One day of the journal.
class Day {
  Day({required this.card, this.mood, this.check, this.note = ''});

  factory Day.fromMap(Map<String, dynamic> m) => Day(
      card: ((m['card'] as num?)?.toInt() ?? 0) % cards.length,
      mood: (m['mood'] as num?)?.toInt(),
      check: (m['check'] as num?)?.toInt(),
      note: m['note'] as String? ?? '');

  final int card;

  /// 0 (low) to 4 (great).
  int? mood;

  /// 0 yes, 1 partly, 2 not today.
  int? check;
  String note;

  Map<String, dynamic> toMap() => {'card': card, 'mood': mood, 'check': check, 'note': note};
}

/// A coffee cup the user looked at.
class Cup {
  Cup(this.date, this.photo, this.symbols);

  factory Cup.fromMap(Map<String, dynamic> m) => Cup(m['date'] as String? ?? '', m['photo'] as String? ?? '',
      [for (final s in m['symbols'] as List<dynamic>? ?? const []) (s as num).toInt() % cupSymbols.length]);

  /// Day key; [photo] is a file name in the app's documents folder.
  final String date, photo;
  final List<int> symbols;

  Map<String, dynamic> toMap() => {'date': date, 'photo': photo, 'symbols': symbols};
}

const moods = ['😞', '😕', '😐', '🙂', '😄'];

String dayKey(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Everything the app knows; it all stays on the phone.
class Model extends ChangeNotifier {
  Model(this.prefs, this.folder, {DateTime Function()? clock}) : now = clock ?? DateTime.now {
    final stored = jsonDecode(prefs.getString('days') ?? '{}') as Map<String, dynamic>;
    days = {for (final e in stored.entries) e.key: Day.fromMap(e.value as Map<String, dynamic>)};
    cups = [
      for (final c in jsonDecode(prefs.getString('cups') ?? '[]') as List<dynamic>) Cup.fromMap(c as Map<String, dynamic>)
    ];
    languageCode = language;
  }

  final SharedPreferences prefs;
  final Directory folder;
  final DateTime Function() now;
  late Map<String, Day> days;
  late List<Cup> cups;

  String get language =>
      prefs.getString('language') ??
      (WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'tr' ? 'tr' : 'en');

  Future<void> setLanguage(String code) async {
    await prefs.setString('language', code);
    languageCode = code;
    notifyListeners();
  }

  Day? get today => days[dayKey(now())];

  /// Draws today's card once. The order differs from phone to phone and a card
  /// does not repeat until the deck has been through.
  Future<Day> draw() async {
    final existing = today;
    if (existing != null) return existing;
    var seed = prefs.getInt('seed');
    if (seed == null) {
      seed = Random().nextInt(1 << 30);
      await prefs.setInt('seed', seed);
    }
    final date = now();
    final number = DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/ 86400000;
    final deck = List<int>.generate(cards.length, (i) => i)..shuffle(Random(seed + number ~/ cards.length));
    final day = Day(card: deck[number % cards.length]);
    days[dayKey(date)] = day;
    await _saveDays();
    return day;
  }

  Future<void> update(void Function(Day day) change) async {
    final day = await draw();
    change(day);
    await _saveDays();
  }

  Future<void> _saveDays() async {
    await prefs.setString('days', jsonEncode({for (final e in days.entries) e.key: e.value.toMap()}));
    notifyListeners();
  }

  File photo(Cup cup) => File('${folder.path}/${cup.photo}');

  Future<void> addCup(List<int> symbols, {File? source}) async {
    var name = '';
    if (source != null) {
      name = 'cup_${now().millisecondsSinceEpoch}.jpg';
      await source.copy('${folder.path}/$name');
    }
    cups.insert(0, Cup(dayKey(now()), name, List.of(symbols)));
    await prefs.setString('cups', jsonEncode([for (final c in cups) c.toMap()]));
    notifyListeners();
  }

  /// Days of the current month, newest first.
  List<MapEntry<String, Day>> get month {
    final prefix = dayKey(now()).substring(0, 7);
    return days.entries.where((e) => e.key.startsWith(prefix)).toList()..sort((a, b) => b.key.compareTo(a.key));
  }

  /// The mood chosen most often this month, or null.
  int? get usualMood {
    final counts = <int, int>{};
    for (final e in month) {
      final mood = e.value.mood;
      if (mood != null) counts[mood] = (counts[mood] ?? 0) + 1;
    }
    if (counts.isEmpty) return null;
    return counts.entries.reduce((a, b) => b.value > a.value ? b : a).key;
  }

  /// Symbols marked more than once this month, most frequent first.
  List<MapEntry<int, int>> get returningSymbols {
    final prefix = dayKey(now()).substring(0, 7);
    final counts = <int, int>{};
    for (final cup in cups.where((c) => c.date.startsWith(prefix))) {
      for (final s in cup.symbols) {
        counts[s] = (counts[s] ?? 0) + 1;
      }
    }
    return counts.entries.where((e) => e.value > 1).toList()..sort((a, b) => b.value.compareTo(a.value));
  }

  Future<void> deleteAll() async {
    for (final cup in cups.where((c) => c.photo.isNotEmpty)) {
      final file = photo(cup);
      if (file.existsSync()) file.deleteSync();
    }
    days = {};
    cups = [];
    await prefs.remove('days');
    await prefs.remove('cups');
    notifyListeners();
  }
}
