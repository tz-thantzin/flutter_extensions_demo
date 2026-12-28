import 'package:flutter/material.dart';

extension LayoutExtensions on Widget {
  Widget paddingOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => Padding(
    padding: EdgeInsets.only(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
    ),
    child: this,
  );

  Widget marginSymmetric({double horizontal = 0, double vertical = 0}) =>
      Container(
        margin: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: this,
      );

  Widget sized({double? width, double? height}) =>
      SizedBox(width: width, height: height, child: this);

  Widget bordered({
    Color color = Colors.transparent,
    Color borderColor = Colors.blueGrey,
    double borderWidth = 1,
    double radius = 12,
  }) => DecoratedBox(
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: borderColor, width: borderWidth),
      borderRadius: BorderRadius.circular(radius),
    ),
    child: this,
  );

  /// Out-of-range values are clamped to 0..1.
  Widget faded(double opacity) =>
      Opacity(opacity: opacity.clamp(0.0, 1.0), child: this);

  /// One turn is 90 degrees clockwise.
  Widget quarterTurns(int turns) =>
      RotatedBox(quarterTurns: turns, child: this);
}

extension StringDisplayExtensions on String {
  bool get isBlank => trim().isEmpty;

  // Uses characters rather than indexes so emoji don't get cut in half.
  String get capitalizeFirst =>
      isEmpty ? this : '${characters.first.toUpperCase()}${characters.skip(1)}';

  String get titleCase => _words.map((word) => word.capitalizeFirst).join(' ');

  /// First letter of the first two words.
  String get initials =>
      _words.take(2).map((word) => word.characters.first.toUpperCase()).join();

  Iterable<String> get _words =>
      split(RegExp(r'\s+')).where((word) => word.isNotEmpty);
}
