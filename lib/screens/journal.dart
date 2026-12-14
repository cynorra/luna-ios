import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../content.dart';
import '../model.dart';
import '../strings.dart';
import '../theme.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen(this.model, {super.key});
  final Model model;

  String _date(String key) => DateFormat('d MMMM', languageCode).format(DateTime.parse(key));

  @override
  Widget build(BuildContext context) {
    final month = model.month;
    final mood = model.usualMood;
    final returning = model.returningSymbols;
    final history = model.days.entries.toList()..sort((a, b) => b.key.compareTo(a.key));
    return ListView(padding: const EdgeInsets.all(20), children: [
      PageTitle(t('journal_title'), t('month')),
      Row(children: [
        _Stat('${month.length}', t('days')),
        _Stat('${month.where((e) => e.value.check == 0).length}', t('kept')),
        _Stat(mood == null ? '–' : moods[mood], t('avg_mood')),
      ]),
      const SizedBox(height: 16),
      if (returning.isNotEmpty) ...[
        Text(t('top_symbols'), style: serif(20)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, children: [
          for (final e in returning.take(6))
            Chip(label: Text('${cupSymbols[e.key].emoji} ${pick(cupSymbols[e.key].nameEn, cupSymbols[e.key].nameTr)} ×${e.value}')),
        ]),
        const SizedBox(height: 16),
      ],
      if (history.isEmpty && model.cups.isEmpty) Text(t('journal_empty'), style: const TextStyle(color: paperDim)),
      if (history.isNotEmpty) Text(t('history'), style: serif(20)),
      const SizedBox(height: 8),
      for (final e in history.take(60))
        Panel(
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(cards[e.value.card].emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${_date(e.key)} · ${pick(cards[e.value.card].titleEn, cards[e.value.card].titleTr)}'),
                if (e.value.note.isNotEmpty) Text(e.value.note, style: const TextStyle(color: paperDim)),
              ]),
            ),
            if (e.value.mood != null) Text(moods[e.value.mood!], style: const TextStyle(fontSize: 20)),
          ]),
        ),
      if (model.cups.isNotEmpty) ...[
        const SizedBox(height: 8),
        Text(t('cups'), style: serif(20)),
        const SizedBox(height: 8),
        for (final cup in model.cups.take(30))
          Panel(
            child: Row(children: [
              if (cup.photo.isNotEmpty && model.photo(cup).existsSync())
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(model.photo(cup), width: 56, height: 56, fit: BoxFit.cover)),
                ),
              Expanded(child: Text(_date(cup.date))),
              Text(cup.symbols.map((s) => cupSymbols[s].emoji).join(' '), style: const TextStyle(fontSize: 20)),
            ]),
          ),
      ],
    ]);
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value, label;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(children: [
          Text(value, style: serif(26, color: accent)),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(color: paperDim, fontSize: 12)),
        ]),
      );
}
