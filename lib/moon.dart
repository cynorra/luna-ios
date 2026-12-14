import 'dart:math';

/// Moon phase from the main terms of Meeus, Astronomical Algorithms, ch. 48.
/// Good to about one percent of illumination.
class Moon {
  Moon._(this.elongation);

  /// Degrees the moon is ahead of the sun: 0 new, 180 full.
  final double elongation;

  factory Moon.at(DateTime time) {
    final jd = time.toUtc().millisecondsSinceEpoch / 86400000 + 2440587.5;
    final c = (jd - 2451545.0) / 36525;
    double rad(double d) => d * pi / 180;
    final d = 297.8501921 + 445267.1114034 * c;
    final m = 357.5291092 + 35999.0502909 * c;
    final mp = 134.9633964 + 477198.8675055 * c;
    final e = d +
        6.289 * sin(rad(mp)) -
        2.100 * sin(rad(m)) +
        1.274 * sin(rad(2 * d - mp)) +
        0.658 * sin(rad(2 * d)) +
        0.214 * sin(rad(2 * mp)) +
        0.110 * sin(rad(d));
    return Moon._(((e % 360) + 360) % 360);
  }

  double get illumination => (1 - cos(elongation * pi / 180)) / 2;

  /// 0 new, 2 first quarter, 4 full, 6 last quarter.
  int get phase => ((elongation + 22.5) ~/ 45) % 8;

  static const emojis = ['🌑', '🌒', '🌓', '🌔', '🌕', '🌖', '🌗', '🌘'];
  String get emoji => emojis[phase];

  /// The next moment the elongation reaches [target] (0 new, 180 full), to the hour.
  static DateTime next(double target, DateTime from) {
    double ahead(DateTime t) => (Moon.at(t).elongation - target + 360) % 360;
    var time = from;
    var last = ahead(time);
    for (var i = 0; i < 24 * 32; i++) {
      final later = time.add(const Duration(hours: 1));
      final value = ahead(later);
      if (value < last - 180) return later;
      time = later;
      last = value;
    }
    return time;
  }
}
