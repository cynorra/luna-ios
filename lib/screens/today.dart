import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../content.dart';
import '../model.dart';
import '../strings.dart';
import '../theme.dart';
import 'settings.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen(this.model, {super.key});
  final Model model;
  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  late final _note = TextEditingController(text: widget.model.today?.note ?? '');

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    final day = m.today;
    return ListView(padding: const EdgeInsets.all(20), children: [
      Row(children: [
        Expanded(child: Text(DateFormat('d MMMM EEEE', languageCode).format(m.now()), style: const TextStyle(color: accent))),
        IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsScreen(m)))),
      ]),
      PageTitle(t('today_title'), t('today_subtitle')),
      if (day == null)
        FilledButton.icon(onPressed: m.draw, icon: const Icon(Icons.auto_awesome), label: Text(t('draw')))
      else ...[
        CardPanel(cards[day.card]),
        const SizedBox(height: 8),
        Text(t('mood'), style: serif(19)),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          for (final (i, face) in moods.indexed)
            ChoiceChip(
                label: Text(face, style: const TextStyle(fontSize: 22)),
                showCheckmark: false,
                selected: day.mood == i,
                onSelected: (_) => m.update((d) => d.mood = i)),
        ]),
        const SizedBox(height: 20),
        Text(t('checkin'), style: serif(19)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, children: [
          for (final (i, key) in const ['check_yes', 'check_partly', 'check_no'].indexed)
            ChoiceChip(label: Text(t(key)), selected: day.check == i, onSelected: (_) => m.update((d) => d.check = i)),
        ]),
        const SizedBox(height: 20),
        TextField(
          controller: _note,
          maxLength: 300,
          maxLines: 3,
          minLines: 1,
          decoration: InputDecoration(hintText: t('note'), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
        ),
        OutlinedButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              FocusScope.of(context).unfocus();
              await m.update((d) => d.note = _note.text.trim());
              messenger.showSnackBar(SnackBar(content: Text(t('saved'))));
            },
            child: Text(t('save'))),
      ],
      const SizedBox(height: 16),
      Text(t('disclaimer'), style: const TextStyle(color: paperFaint, fontSize: 12)),
    ]);
  }
}

class CardPanel extends StatelessWidget {
  const CardPanel(this.card, {super.key});
  final ReflectionCard card;

  @override
  Widget build(BuildContext context) => Panel(
        child: Column(children: [
          Text(card.emoji, style: const TextStyle(fontSize: 64)),
          const SizedBox(height: 8),
          Text(pick(card.titleEn, card.titleTr), style: serif(26, color: accent)),
          const SizedBox(height: 10),
          Text(pick(card.textEn, card.textTr), textAlign: TextAlign.center, style: const TextStyle(height: 1.45)),
          const SizedBox(height: 14),
          Text(t('intention'), style: const TextStyle(color: paperDim, fontSize: 12)),
          const SizedBox(height: 4),
          Text(pick(card.intentionEn, card.intentionTr), textAlign: TextAlign.center, style: serif(17)),
        ]),
      );
}
