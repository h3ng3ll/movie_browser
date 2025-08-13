import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final Widget child;
  final BorderRadiusGeometry? borderRadius;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final Color? color;
  final Gradient? gradient;

  const CustomContainer({
    super.key,
    required this.child,
    this.borderRadius,
    this.width,
    this.height,
    this.padding,
    this.onTap,
    this.color,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final defaultRadius = BorderRadius.circular(16);

    return InkWell(
      // borderRadius: borderRadius ?? defaultRadius,
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding ?? const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient:
              gradient ??
              LinearGradient(
                colors: [
                  Colors.deepPurple.shade500,
                  Colors.deepPurple.shade300,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
          color: gradient == null ? (color ?? Colors.deepPurple) : null,
          borderRadius: borderRadius ?? defaultRadius,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 8),
              blurRadius: 16,
              spreadRadius: 0,
              color: Colors.deepPurple.withValues(
                alpha: 0.3,
              ),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
