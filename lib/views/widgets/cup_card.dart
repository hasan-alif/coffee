import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/design_tokens.dart';
import '../../models/coffee_item.dart';

class CupCard extends StatelessWidget {
  const CupCard({super.key, required this.coffee, required this.isActive, required this.carouselHeight});

  final CoffeeItem coffee;
  final bool isActive;
  final double carouselHeight;

  @override
  Widget build(BuildContext context) {
    final imgH = carouselHeight * 0.78;
    final haloH = carouselHeight * 0.68;

    return TweenAnimationBuilder<double>(
      tween: Tween(end: isActive ? 1.0 : 0.84),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: AnimatedOpacity(
        opacity: isActive ? 1.0 : 0.38,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Padding(
          padding: EdgeInsets.only(top: isActive ? 0 : carouselHeight * 0.10, left: Tok.m, right: Tok.m),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOut,
                width: isActive ? haloH : haloH * 0.65,
                height: isActive ? haloH : haloH * 0.65,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: coffee.accentColor.withValues(alpha: isActive ? 0.30 : 0.06),
                      blurRadius: 55,
                      spreadRadius: isActive ? 8 : 2,
                    ),
                  ],
                ),
              ),

              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: imgH, maxWidth: imgH),
                child: Image.asset(
                  coffee.imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    CupertinoIcons.info_circle,
                    size: imgH * 0.55,
                    color: coffee.accentColor.withValues(alpha: 0.75),
                  ),
                ),
              ),

              if (isActive)
                Positioned(
                  top: 0,
                  right: 4,
                  child: _PillBadge(label: coffee.badge, color: coffee.accentColor),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillBadge extends StatelessWidget {
  const _PillBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: color.withValues(alpha: 0.38), width: 0.7),
          ),
          child: Text(
            label.toUpperCase(),
            style: GoogleFonts.dmSans(color: color, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.9),
          ),
        ),
      ),
    );
  }
}
