import 'dart:io' show Directory, File;
import 'content.dart';
import 'model.dart';

/// Store screenshot mode: only in simulator builds made with SHOTS=true.
const screenshotMode = bool.fromEnvironment('SHOTS');

/// Dart cannot read environment variables on iOS, so the workflow writes the
/// screen and the language to a file in the app's temporary folder.
String _setting(int line) {
  if (!screenshotMode) return '';
  try {
    final lines = File('${Directory.systemTemp.path}/shot').readAsLinesSync();
    return line < lines.length ? lines[line].trim() : '';
  } catch (_) {
    return '';
  }
}

final shot = _setting(0);
final shotLanguage = _setting(1);

/// Sample entries, kept on the simulator only.
Future<void> prepareShots(Model model) async {
  await model.deleteAll();
  await model.setLanguage(shotLanguage == 'tr' ? 'tr' : 'en');
  final today = await model.draw();
  for (var i = 1; i < 6; i++) {
    final date = model.now().subtract(Duration(days: i));
    model.days[dayKey(date)] = Day(card: (today.card + i * 7) % cards.length, mood: 2 + i % 3, check: i % 4 == 0 ? 1 : 0);
  }
  await model.update((day) => day.mood = 3);
  await model.addCup([0, 5, 9]);
  await model.addCup([0, 3]);
}
