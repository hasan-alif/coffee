import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/design_tokens.dart';
import '../../models/coffee_item.dart';

class OrderPanel extends StatelessWidget {
  const OrderPanel({
    super.key,
    required this.item,
    required this.selectedSize,
    required this.quantity,
    required this.onSizeChanged,
    required this.onQuantityChanged,
    required this.onAddToCart,
  });

  final CoffeeItem item;
  final CoffeeSize selectedSize;
  final int quantity;
  final ValueChanged<CoffeeSize> onSizeChanged;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    final unitPrice = item.priceFor(selectedSize);
    final total = unitPrice * quantity;

    return ClipRRect(
      borderRadius: BorderRadius.circular(Tok.rXXL),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: Tok.glassSigma, sigmaY: Tok.glassSigma),
        child: Container(
          decoration: BoxDecoration(
            color: Tok.glassColor,
            borderRadius: BorderRadius.circular(Tok.rXXL),
            border: Border.all(color: Tok.glassBorder, width: 0.7),
          ),
          padding: const EdgeInsets.all(Tok.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _PanelLabel('Cup Size'),
              const SizedBox(height: Tok.s),
              IntrinsicHeight(
                child: Row(
                  children: [
                    for (int i = 0; i < CoffeeSize.values.length; i++) ...[
                      if (i > 0) const SizedBox(width: Tok.xs + 2),
                      Expanded(
                        child: SizeCard(
                          size: CoffeeSize.values[i],
                          isSelected: CoffeeSize.values[i] == selectedSize,
                          accentColor: item.accentColor,
                          unitPrice: item.priceFor(CoffeeSize.values[i]),
                          onTap: () => onSizeChanged(CoffeeSize.values[i]),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: Tok.m),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _PanelLabel('Quantity'),
                      const SizedBox(height: Tok.xs + 2),
                      QuantityStepper(value: quantity, accentColor: item.accentColor, onChanged: onQuantityChanged),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'TOTAL',
                        style: GoogleFonts.dmSans(
                          color: Tok.textTertiary,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 2),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                        child: Text(
                          '£${total.toStringAsFixed(2)}',
                          key: ValueKey(total.toStringAsFixed(2)),
                          style: GoogleFonts.playfairDisplay(
                            color: Tok.textPrimary,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: Tok.m),
              AddToCartButton(accentColor: item.accentColor, onTap: onAddToCart),
            ],
          ),
        ),
      ),
    );
  }
}

class _PanelLabel extends StatelessWidget {
  const _PanelLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.dmSans(color: Tok.textTertiary, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.8),
    );
  }
}

class SizeCard extends StatelessWidget {
  const SizeCard({
    super.key,
    required this.size,
    required this.isSelected,
    required this.accentColor,
    required this.unitPrice,
    required this.onTap,
  });

  final CoffeeSize size;
  final bool isSelected;
  final Color accentColor;
  final double unitPrice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: Tok.m - 2),
        decoration: BoxDecoration(
          color: isSelected ? accentColor : Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(Tok.rL),
          border: Border.all(color: isSelected ? accentColor : Tok.glassBorder, width: 0.8),
          boxShadow: isSelected
              ? [BoxShadow(color: accentColor.withValues(alpha: 0.34), blurRadius: 14, offset: const Offset(0, 5))]
              : const [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              size.label,
              style: GoogleFonts.playfairDisplay(
                color: isSelected ? Colors.black87 : Tok.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              size.volume,
              style: GoogleFonts.dmSans(
                color: isSelected ? Colors.black54 : Tok.textTertiary,
                fontSize: 9,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              '£${unitPrice.toStringAsFixed(2)}',
              style: GoogleFonts.dmSans(
                color: isSelected ? Colors.black.withValues(alpha: 0.65) : Colors.white.withValues(alpha: 0.42),
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({super.key, required this.value, required this.accentColor, required this.onChanged});

  final int value;
  final Color accentColor;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Tok.rM),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(Tok.rM),
            border: Border.all(color: Tok.glassBorder, width: 0.7),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StepBtn(icon: CupertinoIcons.minus, enabled: value > 1, onTap: () => onChanged(-1)),
              SizedBox(
                width: 30,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                  child: Text(
                    '$value',
                    key: ValueKey(value),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(color: Tok.textPrimary, fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              _StepBtn(icon: CupertinoIcons.plus, enabled: value < 9, onTap: () => onChanged(1)),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepBtn extends StatelessWidget {
  const _StepBtn({required this.icon, required this.enabled, required this.onTap});

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      onPressed: enabled ? onTap : null,
      child: Icon(icon, size: 14, color: enabled ? Colors.white : Colors.white.withValues(alpha: 0.18)),
    );
  }
}

class AddToCartButton extends StatefulWidget {
  const AddToCartButton({super.key, required this.accentColor, required this.onTap});

  final Color accentColor;
  final VoidCallback onTap;

  @override
  State<AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<AddToCartButton> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      reverseDuration: const Duration(milliseconds: 150),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: GestureDetector(
        onTapDown: (_) => _ctrl.reverse(),
        onTapUp: (_) {
          _ctrl.forward();
          widget.onTap();
        },
        onTapCancel: () => _ctrl.forward(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Tok.rL),
            gradient: LinearGradient(
              colors: [widget.accentColor, Color.lerp(widget.accentColor, Colors.white, 0.20)!],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(color: widget.accentColor.withValues(alpha: 0.42), blurRadius: 20, offset: const Offset(0, 8)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(CupertinoIcons.bag_badge_plus, color: Colors.black87, size: 19),
              const SizedBox(width: Tok.s),
              Text(
                'Add to Cart',
                style: GoogleFonts.dmSans(
                  color: Colors.black87,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
