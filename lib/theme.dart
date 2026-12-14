import 'package:flutter/material.dart';

const ink = Color(0xFF120E24);
const surface = Color(0xFF1C1638);
const surfaceHigh = Color(0xFF261E4A);
const line = Color(0xFF3A2F68);
const paper = Color(0xFFF4F1FF);
const paperDim = Color(0xFFB7AFDA);
const paperFaint = Color(0xFF80779F);
const accent = Color(0xFFF0C36A);
const accentSoft = Color(0x26F0C36A);
const accentOn = Color(0xFF241903);
const ok = Color(0xFF93C9A6);
const bad = Color(0xFFEA8A80);

TextStyle serif(double size, {Color color = paper, FontWeight weight = FontWeight.w700}) =>
    TextStyle(fontSize: size, color: color, fontWeight: weight, height: 1.2);

ThemeData appTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: ink,
    colorScheme: const ColorScheme.dark(
        primary: accent, onPrimary: accentOn, surface: surface, onSurface: paper, secondary: accent),
    textTheme: base.textTheme.apply(bodyColor: paper, displayColor: paper),
    appBarTheme: const AppBarTheme(backgroundColor: ink, surfaceTintColor: Colors.transparent),
    navigationBarTheme: const NavigationBarThemeData(backgroundColor: surface, indicatorColor: accentSoft),
    filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: accentOn,
            minimumSize: const Size.fromHeight(52),
            textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16))),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
            foregroundColor: paper,
            side: const BorderSide(color: line),
            minimumSize: const Size.fromHeight(48))),
    dialogTheme: const DialogThemeData(backgroundColor: surfaceHigh),
    snackBarTheme: const SnackBarThemeData(
        backgroundColor: surfaceHigh, contentTextStyle: TextStyle(color: paper)),
  );
}

/// The rounded panel used across the screens.
class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.onTap, this.padding = const EdgeInsets.all(18)});
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Material(
          color: surface,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18), side: const BorderSide(color: line)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(onTap: onTap, child: Padding(padding: padding, child: child)),
        ),
      );
}

class PageTitle extends StatelessWidget {
  const PageTitle(this.title, [this.subtitle, Key? key]) : super(key: key);
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: serif(32)),
          if (subtitle != null)
            Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(subtitle!, style: const TextStyle(color: paperDim))),
        ]),
      );
}
