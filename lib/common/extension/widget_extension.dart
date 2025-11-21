import 'package:flutter/material.dart';

extension WidgetExtension on Widget {
  Widget fill() {
    return Positioned.fill(child: this);
  }

  Widget fillOnly({
    double top = 0,
    double left = 0,
    double bottom = 0,
    double right = 0,
  }) {
    return Positioned.fill(
      top: top,
      left: left,
      bottom: bottom,
      right: right,
      child: this,
    );
  }

  Widget sliverToBox() {
    return SliverToBoxAdapter(child: this);
  }
}
