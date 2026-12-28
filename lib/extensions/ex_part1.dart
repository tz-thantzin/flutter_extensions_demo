import 'package:flutter/material.dart';

extension OnTapExtension on Widget {
  /// Opaque by default so empty space inside the widget is tappable too.
  Widget onTap(
    VoidCallback onTap, {
    HitTestBehavior behavior = HitTestBehavior.opaque,
  }) {
    return GestureDetector(onTap: onTap, behavior: behavior, child: this);
  }
}

extension PaddingExtension on Widget {
  Widget paddingAll(double value) =>
      Padding(padding: EdgeInsets.all(value), child: this);

  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) =>
      Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: this,
      );
}

extension MarginExtension on Widget {
  Widget marginAll(double value) =>
      Container(margin: EdgeInsets.all(value), child: this);
}

extension VisibilityExtension on Widget {
  /// Removes the widget from the tree when hidden, so its state is lost.
  /// Use [Visibility] with `maintainState` if you need to keep it.
  Widget visible(bool isVisible) => isVisible ? this : const SizedBox.shrink();
}

extension CenterExtension on Widget {
  Widget center() => Center(child: this);
}

/// Only valid on direct children of a [Row], [Column] or [Flex].
extension FlexExtension on Widget {
  Widget expanded({int flex = 1}) => Expanded(flex: flex, child: this);

  Widget flexible({int flex = 1}) => Flexible(flex: flex, child: this);
}

extension CardExtension on Widget {
  Widget card({
    EdgeInsets padding = const EdgeInsets.all(12),
    double elevation = 3,
    double borderRadius = 12,
  }) {
    return Card(
      elevation: elevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Padding(padding: padding, child: this),
    );
  }
}

extension RoundedExtension on Widget {
  Widget rounded(double radius) =>
      ClipRRect(borderRadius: BorderRadius.circular(radius), child: this);
}

extension BackgroundExtension on Widget {
  Widget backgroundColor(Color color) => ColoredBox(color: color, child: this);
}

extension AlignExtension on Widget {
  Widget align([Alignment alignment = Alignment.center]) =>
      Align(alignment: alignment, child: this);
}
