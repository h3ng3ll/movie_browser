import 'package:flutter/cupertino.dart';

class RoundedTabIndicator extends Decoration {
  final Color color;
  final double height;
  final double radius;

  const RoundedTabIndicator({
    required this.color,
    required this.height,
    required this.radius,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _RoundedTabIndicatorPainter(
      color: color,
      height: height,
      radius: radius,
    );
  }
}

class _RoundedTabIndicatorPainter extends BoxPainter {
  final Color color;
  final double height;
  final double radius;

  _RoundedTabIndicatorPainter({
    required this.color,
    required this.height,
    required this.radius,
  });

  @override
  void paint(
    Canvas canvas,
    Offset offset,
    ImageConfiguration configuration,
  ) {
    final Size size = configuration.size!;
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Rect rect = Rect.fromLTWH(
      offset.dx,
      offset.dy + size.height - height,
      size.width,
      height,
    );
    final RRect roundedRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(
        radius,
      ),
    );
    canvas.drawRRect(
      roundedRect,
      paint,
    );
  }
}
