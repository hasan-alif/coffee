
import 'dart:ui';
import 'package:flutter/material.dart';


class GlowLayer extends StatelessWidget {
  const GlowLayer({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -90, right: -80,
          child: _Orb(color: color.withValues(alpha: 0.20), size: 280),
        ),
        Positioned(
          bottom: -110, left: -80,
          child: _Orb(color: color.withValues(alpha: 0.14), size: 320),
        ),
      ],
    );
  }
}


class _Orb extends StatelessWidget {
  const _Orb({required this.color, required this.size});

  final Color  color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
