import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../content.dart';
import '../model.dart';
import '../shots.dart';
import '../strings.dart';
import '../theme.dart';

class CupScreen extends StatefulWidget {
  const CupScreen(this.model, {super.key});
  final Model model;
  @override
  State<CupScreen> createState() => _CupScreenState();
}

class _CupScreenState extends State<CupScreen> {
  File? _photo;
  final _marked = <int>[if (screenshotMode && shot == 'cup') ...[0, 5, 9]];

  Future<void> _add(ImageSource source) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final file = await ImagePicker().pickImage(source: source, maxWidth: 1600, imageQuality: 85);
      if (file != null && mounted) setState(() => _photo = File(file.path));
    } catch (e) {
      debugPrint('Photo not added: $e');
      messenger.showSnackBar(SnackBar(content: Text(t('photo_failed'))));
    }
  }

  void _toggle(int i) => setState(() {
        if (_marked.remove(i)) return;
        if (_marked.length < 5) _marked.add(i);
      });

  Future<void> _keep() async {
    final messenger = ScaffoldMessenger.of(context);
    await widget.model.addCup(_marked, source: _photo);
    if (!mounted) return;
    setState(() {
      _marked.clear();
      _photo = null;
    });
    messenger.showSnackBar(SnackBar(content: Text(t('saved'))));
  }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        PageTitle(t('cup_title'), t('cup_subtitle')),
        if (_photo != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.file(_photo!, height: 260, fit: BoxFit.cover)),
          ),
        Row(children: [
          Expanded(
              child: OutlinedButton.icon(
                  onPressed: () => _add(ImageSource.camera), icon: const Icon(Icons.photo_camera_outlined), label: Text(t('camera')))),
          const SizedBox(width: 10),
          Expanded(
              child: OutlinedButton.icon(
                  onPressed: () => _add(ImageSource.gallery), icon: const Icon(Icons.photo_outlined), label: Text(t('gallery')))),
        ]),
        const SizedBox(height: 18),
        if (_marked.isNotEmpty) ...[
          Text(t('reading'), style: serif(22)),
          const SizedBox(height: 8),
          for (final i in _marked) SymbolPanel(cupSymbols[i]),
          FilledButton(onPressed: _keep, child: Text(t('keep'))),
          const SizedBox(height: 18),
        ],
        Text(t('mark'), style: serif(19)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (i, s) in cupSymbols.indexed)
            FilterChip(
                label: Text('${s.emoji} ${pick(s.nameEn, s.nameTr)}'),
                showCheckmark: false,
                selected: _marked.contains(i),
                onSelected: (_) => _toggle(i)),
        ]),
        const SizedBox(height: 16),
        Text(t('disclaimer'), style: const TextStyle(color: paperFaint, fontSize: 12)),
      ]);
}

class SymbolPanel extends StatelessWidget {
  const SymbolPanel(this.symbol, {super.key});
  final CupSymbol symbol;

  @override
  Widget build(BuildContext context) => Panel(
        child: Row(children: [
          Text(symbol.emoji, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(pick(symbol.nameEn, symbol.nameTr), style: serif(17, color: accent)),
              Text(pick(symbol.meaningEn, symbol.meaningTr)),
            ]),
          ),
        ]),
      );
}
