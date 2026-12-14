import 'dart:io' show Directory, File;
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
  await model.update((day) => day.mood = 3);
  await model.addCup([0, 5, 9]);
  await model.addCup([0, 3]);
}
