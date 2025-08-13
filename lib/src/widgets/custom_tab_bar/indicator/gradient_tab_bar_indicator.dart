
import 'package:flutter/material.dart';

class GradientTabIndicator extends Decoration {
  final Gradient gradient;
  final double height;
  final double radius;

  const GradientTabIndicator({
    required this.gradient,
    required this.height,
    required this.radius,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _GradientPainter(this, onChanged);
  }
}

class _GradientPainter extends BoxPainter {
  final GradientTabIndicator decoration;

  _GradientPainter(this.decoration, VoidCallback? onChanged) : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Paint paint = Paint()
      ..shader = decoration.gradient.createShader(
        Rect.fromLTWH(
          offset.dx,
          configuration.size!.height - decoration.height,
          configuration.size!.width,
          decoration.height,
        ),
      )
      ..isAntiAlias = true;

    final Rect rect = Rect.fromLTWH(
      offset.dx,
      configuration.size!.height - decoration.height,
      configuration.size!.width,
      decoration.height,
    );

    final RRect rRect = RRect.fromRectAndRadius(rect, Radius.circular(decoration.radius));
    canvas.drawRRect(rRect, paint);
  }
}