import 'package:flutter/material.dart';
import 'ads.dart';
import 'model.dart';
import 'screens/cup.dart';
import 'screens/journal.dart';
import 'screens/moon.dart';
import 'screens/today.dart';
import 'shots.dart';
import 'strings.dart';
import 'theme.dart';

class LunaApp extends StatelessWidget {
  const LunaApp(this.model, {super.key});
  final Model model;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: model,
        builder: (context, _) => MaterialApp(
          title: 'Luna',
          debugShowCheckedModeBanner: false,
          theme: appTheme(),
          home: Home(model),
        ),
      );
}

class Home extends StatefulWidget {
  const Home(this.model, {super.key});
  final Model model;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _tab = const {'cup': 1, 'moon': 2, 'journal': 3}[shot] ?? 0;

  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    final screens = <Widget>[TodayScreen(m), CupScreen(m), MoonScreen(m), JournalScreen(m)];
    return Scaffold(
      body: SafeArea(bottom: false, child: screens[_tab]),
      bottomNavigationBar: Column(mainAxisSize: MainAxisSize.min, children: [
        const BannerSlot(),
        NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.wb_twilight), label: t('nav_today')),
            NavigationDestination(icon: const Icon(Icons.coffee_outlined), label: t('nav_cup')),
            NavigationDestination(icon: const Icon(Icons.nightlight_outlined), label: t('nav_moon')),
            NavigationDestination(icon: const Icon(Icons.auto_stories_outlined), label: t('nav_journal')),
          ],
        ),
      ]),
    );
  }
}
