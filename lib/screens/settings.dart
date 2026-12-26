import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../ads.dart';
import '../links.dart';
import '../model.dart';
import '../reminders.dart';
import '../strings.dart';
import '../theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen(this.model, {super.key});
  final Model model;
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Model get model => widget.model;

  Future<void> _reminder(bool on) async {
    var enabled = false;
    if (on) {
      enabled = await Reminders.enable();
    } else {
      await Reminders.disable();
    }
    await model.prefs.setBool('reminder', enabled);
    if (mounted) setState(() {});
  }

  Future<void> _delete() async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t('delete_all')),
        content: Text(t('delete_body')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t('cancel'))),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(t('delete'))),
        ],
      ),
    );
    if (sure == true) await model.deleteAll();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(t('settings'))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          ListTile(
            title: Text(t('language')),
            trailing: SegmentedButton<String>(
              segments: const [ButtonSegment(value: 'en', label: Text('EN')), ButtonSegment(value: 'tr', label: Text('TR'))],
              selected: {languageCode},
              onSelectionChanged: (s) async {
                await model.setLanguage(s.first);
                if (mounted) setState(() {});
              },
            ),
          ),
          SwitchListTile(title: Text(t('reminder')), value: model.prefs.getBool('reminder') ?? false, onChanged: _reminder),
          ListTile(title: Text(t('privacy')), onTap: () => launchUrl(Uri.parse(privacyUrl), mode: LaunchMode.externalApplication)),
          if (Ads.privacyOptionsRequired) ListTile(title: Text(t('ad_privacy')), onTap: Ads.showPrivacyOptions),
          ListTile(title: Text(t('contact')), onTap: () => launchUrl(Uri(scheme: 'mailto', path: supportEmail, query: 'subject=Luna'))),
          ListTile(title: Text(t('delete_all'), style: const TextStyle(color: bad)), onTap: _delete),
        ]),
      );
}
