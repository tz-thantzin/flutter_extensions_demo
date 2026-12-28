import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

extension TooltipExtension on Widget {
  Widget tooltip(String message) => Tooltip(message: message, child: this);
}

extension ScrollableExtension on Widget {
  Widget scrollable({Axis axis = Axis.vertical}) =>
      SingleChildScrollView(scrollDirection: axis, child: this);
}

extension TextStyleExtension on Text {
  Text bold() => _restyle(const TextStyle(fontWeight: FontWeight.bold));

  Text color(Color color) => _restyle(TextStyle(color: color));

  Text size(double fontSize) => _restyle(TextStyle(fontSize: fontSize));

  // Text has no copyWith, so every field has to be carried over by hand.
  Text _restyle(TextStyle overrides) {
    final newStyle = style?.merge(overrides) ?? overrides;
    final span = textSpan;

    if (span != null) {
      return Text.rich(
        span,
        key: key,
        style: newStyle,
        strutStyle: strutStyle,
        textAlign: textAlign,
        textDirection: textDirection,
        locale: locale,
        softWrap: softWrap,
        overflow: overflow,
        textScaler: textScaler,
        maxLines: maxLines,
        semanticsLabel: semanticsLabel,
        semanticsIdentifier: semanticsIdentifier,
        textWidthBasis: textWidthBasis,
        textHeightBehavior: textHeightBehavior,
        selectionColor: selectionColor,
      );
    }

    return Text(
      data!,
      key: key,
      style: newStyle,
      strutStyle: strutStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      semanticsIdentifier: semanticsIdentifier,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
    );
  }
}

extension AnimateOpacityExtension on Widget {
  Widget animateOpacity({
    required bool visible,
    Duration duration = const Duration(milliseconds: 400),
  }) => AnimatedOpacity(
    opacity: visible ? 1 : 0,
    duration: duration,
    child: this,
  );
}

extension SafeAreaExtension on Widget {
  Widget safe({bool top = true, bool bottom = true}) =>
      SafeArea(top: top, bottom: bottom, child: this);
}

extension DebounceExtension on TextEditingController {
  /// Calls [onChanged] once the text has stopped changing for [duration].
  ///
  /// Call the returned callback in `dispose` to remove the listener and cancel
  /// any pending call.
  VoidCallback addDebouncedListener(
    VoidCallback onChanged, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    var lastText = text;
    Timer? timer;

    void listener() {
      // The controller also notifies on cursor and selection changes.
      if (text == lastText) return;
      lastText = text;
      timer?.cancel();
      timer = Timer(duration, onChanged);
    }

    addListener(listener);
    return () {
      removeListener(listener);
      timer?.cancel();
    };
  }
}

extension ContextExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
  Size get mediaSize => MediaQuery.sizeOf(this);
  double get width => mediaSize.width;
  double get height => mediaSize.height;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

extension ContextSnackBarExtension on BuildContext {
  void showSnackBar(String message, {Color background = Colors.black87}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: background),
    );
  }
}

/// All checks ignore leading and trailing whitespace.
extension TextControllerUtils on TextEditingController {
  String get trimmed => text.trim();
  bool get isEmpty => trimmed.isEmpty;
  bool get isNotEmpty => trimmed.isNotEmpty;

  /// Rough format check for form hints, not full address validation.
  bool get isEmail => _emailPattern.hasMatch(trimmed);
}

extension DateTimeExtension on DateTime {
  /// dd/MM/yyyy
  String toShortDate() => '${_twoDigits(day)}/${_twoDigits(month)}/$year';

  /// HH:mm, 24-hour clock
  String toTime() => '${_twoDigits(hour)}:${_twoDigits(minute)}';

  bool isSameDay(DateTime other) =>
      day == other.day && month == other.month && year == other.year;

  String _twoDigits(int value) => value.toString().padLeft(2, '0');
}
