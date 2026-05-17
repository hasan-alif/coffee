import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/design_tokens.dart';
import '../../models/coffee_item.dart';

class InfoSection extends StatelessWidget {
  const InfoSection({super.key, required this.item});

  final CoffeeItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Tok.xl, Tok.m, Tok.xl, Tok.s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              _RoastTag(roast: item.roast, color: item.accentColor),
              const SizedBox(width: Tok.s),
              Expanded(
                child: Text(
                  item.origin,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(color: Tok.textTertiary, fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),

          const SizedBox(height: Tok.xs + 2),
          Text(
            item.name,
            style: GoogleFonts.playfairDisplay(
              color: Tok.textPrimary,
              fontSize: 30,
              fontWeight: FontWeight.w700,
              height: 1.1,
              letterSpacing: -0.3,
            ),
          ),

          const SizedBox(height: Tok.xs),

          Text(item.tagline, style: GoogleFonts.dmSans(color: Tok.textSecondary, fontSize: 13, height: 1.4)),

          const SizedBox(height: Tok.m),
          Wrap(
            spacing: Tok.s,
            runSpacing: Tok.xs,
            children: [
              _StatPill(
                icon: CupertinoIcons.star_fill,
                value: item.rating.toString(),
                sub: '(${CoffeeItem.fmtCount(item.reviewCount)})',
                color: item.accentColor,
              ),
              _StatPill(
                icon: CupertinoIcons.flame_fill,
                value: '${item.calories}',
                sub: 'kcal',
                color: item.accentColor,
              ),
              _StatPill(icon: CupertinoIcons.time, value: '4–6', sub: 'min', color: item.accentColor),
            ],
          ),

          const SizedBox(height: Tok.m),

          Text(
            'TASTING NOTES',
            style: GoogleFonts.dmSans(
              color: Tok.textTertiary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.9,
            ),
          ),

          const SizedBox(height: Tok.xs + 2),

          Wrap(
            spacing: Tok.s,
            runSpacing: Tok.xs,
            children: item.flavourNotes.map((n) => _NoteChip(label: n, color: item.accentColor)).toList(),
          ),
        ],
      ),
    );
  }
}

class _RoastTag extends StatelessWidget {
  const _RoastTag({required this.roast, required this.color});

  final String roast;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(Tok.rS - 2),
        border: Border.all(color: color.withValues(alpha: 0.28), width: 0.7),
      ),
      child: Text(
        roast.toUpperCase(),
        style: GoogleFonts.dmSans(color: color, fontSize: 9.5, fontWeight: FontWeight.w700, letterSpacing: 0.8),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.icon, required this.value, required this.sub, required this.color});

  final IconData icon;
  final String value;
  final String sub;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Tok.rM),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Tok.glassColor,
            borderRadius: BorderRadius.circular(Tok.rM),
            border: Border.all(color: Tok.glassBorder, width: 0.7),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 12),
              const SizedBox(width: 4),
              Text(
                value,
                style: GoogleFonts.dmSans(color: Tok.textPrimary, fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(width: 3),
              Text(
                sub,
                style: GoogleFonts.dmSans(color: Tok.textTertiary, fontSize: 11, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoteChip extends StatelessWidget {
  const _NoteChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.24), width: 0.7),
      ),
      child: Text(
        label,
        style: GoogleFonts.dmSans(color: color.withValues(alpha: 0.90), fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
