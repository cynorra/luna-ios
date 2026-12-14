import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ads.dart';
import 'app.dart';
import 'model.dart';
import 'shots.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await initializeDateFormatting();
  final model = Model(await SharedPreferences.getInstance(), await getApplicationDocumentsDirectory());
  if (screenshotMode) await prepareShots(model);
  runApp(LunaApp(model));
  if (screenshotMode) return;
  WidgetsBinding.instance.addPostFrameCallback((_) => Ads.initialize());
}
