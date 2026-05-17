import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/design_tokens.dart';

class CoffeeNavBar extends StatelessWidget {
  const CoffeeNavBar({super.key, required this.isFavourite, required this.onFavourite});

  final bool isFavourite;
  final VoidCallback onFavourite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Tok.navBarH,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Tok.xl),
        child: Row(
          children: [
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.maybePop(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(CupertinoIcons.chevron_back, color: Colors.white, size: 19),
                  const SizedBox(width: 2),
                  Text(
                    'Menu',
                    style: GoogleFonts.dmSans(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Text(
                'Order',
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
            ),

            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: onFavourite,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                child: Icon(
                  isFavourite ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                  key: ValueKey(isFavourite),
                  color: isFavourite ? const Color(0xFFFF6B8A) : Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
