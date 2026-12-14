import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model.dart';
import '../moon.dart';
import '../strings.dart';
import '../theme.dart';

class MoonScreen extends StatelessWidget {
  const MoonScreen(this.model, {super.key});
  final Model model;

  @override
  Widget build(BuildContext context) {
    final now = model.now();
    final moon = Moon.at(now);
    String date(DateTime d) => DateFormat('d MMMM EEEE', languageCode).format(d.toLocal());
    final first = DateTime(now.year, now.month);
    final count = DateTime(now.year, now.month + 1, 0).day;
    return ListView(padding: const EdgeInsets.all(20), children: [
      PageTitle(t('moon_title'), t('moon_subtitle')),
      Panel(
        child: Column(children: [
          Text(moon.emoji, style: const TextStyle(fontSize: 96)),
          Text(t('phase_${moon.phase}'), style: serif(26, color: accent)),
          Text(t('illumination', [(moon.illumination * 100).round()]), style: const TextStyle(color: paperDim)),
        ]),
      ),
      Panel(
        child: Column(children: [
          for (final (key, target) in const [('next_new', 0.0), ('next_full', 180.0)])
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(children: [Expanded(child: Text(t(key))), Text(date(Moon.next(target, now)))]),
            ),
        ]),
      ),
      Text(DateFormat('LLLL y', languageCode).format(first), style: serif(20)),
      const SizedBox(height: 10),
      GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (var i = 1; i < first.weekday; i++) const SizedBox(),
          for (var day = 1; day <= count; day++)
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(Moon.at(DateTime(now.year, now.month, day, 21)).emoji, style: const TextStyle(fontSize: 20)),
              Text('$day', style: TextStyle(fontSize: 11, color: day == now.day ? accent : paperDim)),
            ]),
        ],
      ),
    ]);
  }
}
