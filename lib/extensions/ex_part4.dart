import 'package:flutter/material.dart';

extension GapExtension on num {
  SizedBox get verticalGap => SizedBox(height: toDouble());

  SizedBox get horizontalGap => SizedBox(width: toDouble());
}

extension IntDurationExtension on int {
  Duration get milliseconds => Duration(milliseconds: this);
  Duration get seconds => Duration(seconds: this);
  Duration get minutes => Duration(minutes: this);
  Duration get hours => Duration(hours: this);
}

extension DurationFormatExtension on Duration {
  /// mm:ss, or h:mm:ss from one hour up. Negative durations show as 00:00.
  String toClock() {
    final total = isNegative ? 0 : inSeconds;
    final hours = total ~/ 3600;
    final minutes = (total ~/ 60 % 60).toString().padLeft(2, '0');
    final seconds = (total % 60).toString().padLeft(2, '0');

    return hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  }
}

extension IntFormatExtension on int {
  /// 1234567 becomes 1,234,567. Use `NumberFormat` from intl if the separator
  /// has to follow the user's locale.
  String get withCommas =>
      toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => ',');
}

extension SeparatedWidgetsExtension on Iterable<Widget> {
  /// Puts [separator] between the widgets, but not before the first or after
  /// the last. The same instance is reused, so don't give it a key.
  List<Widget> separatedBy(Widget separator) => [
    for (final (index, widget) in indexed) ...[
      if (index > 0) separator,
      widget,
    ],
  ];
}

extension IterableExtension<T> on Iterable<T> {
  double sumBy(num Function(T item) valueOf) =>
      fold(0, (sum, item) => sum + valueOf(item));

  /// Groups keep the order in which their first item appears.
  Map<K, List<T>> groupBy<K>(K Function(T item) keyOf) {
    final groups = <K, List<T>>{};
    for (final item in this) {
      groups.putIfAbsent(keyOf(item), () => []).add(item);
    }
    return groups;
  }
}

extension NullableStringExtension on String? {
  /// Returns [fallback] when the string is null, empty or only whitespace.
  String ifBlank(String fallback) {
    final value = this;
    return value == null || value.trim().isEmpty ? fallback : value;
  }
}

extension ColorExtension on Color {
  Color lighten([double amount = 0.1]) => _shiftLightness(amount);

  Color darken([double amount = 0.1]) => _shiftLightness(-amount);

  /// Black or white, whichever is easier to read on this color.
  Color get onColor =>
      ThemeData.estimateBrightnessForColor(this) == Brightness.dark
      ? Colors.white
      : Colors.black;

  /// #RRGGBB, without the alpha channel.
  String toHex() {
    final rgb = toARGB32() & 0xFFFFFF;
    return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  Color _shiftLightness(double amount) {
    final hsl = HSLColor.fromColor(this);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }
}

extension CalendarDayExtension on DateTime {
  DateTime get startOfDay => DateTime(year, month, day);

  /// Calendar days until [other], ignoring the time of day.
  int daysUntil(DateTime other) {
    // Local days can be 23 or 25 hours long around DST changes, UTC days can't.
    final from = DateTime.utc(year, month, day);
    final to = DateTime.utc(other.year, other.month, other.day);
    return to.difference(from).inDays;
  }
}

extension ContextThemeExtension on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;

  void hideKeyboard() => FocusScope.of(this).unfocus();
}
