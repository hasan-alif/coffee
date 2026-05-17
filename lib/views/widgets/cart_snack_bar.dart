import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/design_tokens.dart';
import '../../models/coffee_item.dart';

class CartSnackBar extends StatelessWidget {
  const CartSnackBar({super.key, required this.item, required this.size, required this.qty, required this.total});

  final CoffeeItem item;
  final CoffeeSize size;
  final int qty;
  final double total;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Tok.rXL),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: Tok.m, horizontal: Tok.l),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.66),
            borderRadius: BorderRadius.circular(Tok.rXL),
            border: Border.all(color: Tok.glassBorder, width: 0.7),
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: item.accentColor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(Tok.rS + 2),
                ),
                child: Icon(Icons.check_circle_rounded, color: item.accentColor, size: 18),
              ),

              const SizedBox(width: Tok.m),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${item.name} added to cart',
                      style: GoogleFonts.dmSans(color: Tok.textPrimary, fontWeight: FontWeight.w700, fontSize: 13.5),
                    ),
                    Text(
                      '${size.label} · ×$qty · £${total.toStringAsFixed(2)}',
                      style: GoogleFonts.dmSans(color: Tok.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: Tok.s),

              Text(
                'View',
                style: GoogleFonts.dmSans(color: item.accentColor, fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
