import 'package:flutter/material.dart';

import '../models/coffee_item.dart';
import '../viewmodels/coffee_selection_viewmodel.dart';
import 'widgets/cart_snack_bar.dart';
import 'widgets/cup_card.dart';
import 'widgets/glow_layer.dart';
import 'widgets/info_section.dart';
import 'widgets/nav_bar.dart';
import 'widgets/order_panel.dart';
import 'widgets/page_dots.dart';

class CoffeeSelectionPage extends StatefulWidget {
  const CoffeeSelectionPage({super.key});

  @override
  State<CoffeeSelectionPage> createState() => _CoffeeSelectionPageState();
}

class _CoffeeSelectionPageState extends State<CoffeeSelectionPage> {
  late final CoffeeSelectionViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = CoffeeSelectionViewModel();
    _vm.addListener(_onVmChanged);
  }

  @override
  void dispose() {
    _vm.removeListener(_onVmChanged);
    _vm.dispose();
    super.dispose();
  }

  void _onVmChanged() => setState(() {});

  void _handleAddToCart() {
    final snapshot = _vm.addToCart();
    final mq = MediaQuery.of(context);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          duration: const Duration(seconds: 3),
          margin: EdgeInsets.fromLTRB(16, 0, 16, mq.padding.bottom + 12),
          content: CartSnackBar(item: snapshot.item, size: snapshot.size, qty: snapshot.qty, total: snapshot.total),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final item = _vm.currentItem;
    final safeH = mq.size.height - mq.padding.top - mq.padding.bottom;
    final carouselH = (safeH * 0.28).clamp(140.0, 230.0);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.15, -0.65),
                radius: 1.55,
                colors: [item.midColor, item.darkColor, Colors.black],
                stops: const [0.0, 0.40, 1.0],
              ),
            ),
          ),

          GlowLayer(color: item.accentColor),

          SafeArea(
            bottom: false,
            child: Column(
              children: [
                CoffeeNavBar(isFavourite: _vm.isFavourite, onFavourite: _vm.toggleFavourite),

                SizedBox(
                  height: carouselH,
                  child: PageView.builder(
                    controller: _vm.pageController,
                    itemCount: CoffeeItem.catalogue.length,
                    onPageChanged: _vm.onPageChanged,
                    itemBuilder: (_, i) => CupCard(
                      coffee: CoffeeItem.catalogue[i],
                      isActive: i == _vm.currentIndex,
                      carouselHeight: carouselH,
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: PageDots(
                    count: CoffeeItem.catalogue.length,
                    current: _vm.currentIndex,
                    color: item.accentColor,
                  ),
                ),

                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.03),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                        child: child,
                      ),
                    ),
                    child: InfoSection(key: ValueKey(item.name), item: item),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, mq.padding.bottom + 16),
                  child: OrderPanel(
                    item: item,
                    selectedSize: _vm.selectedSize,
                    quantity: _vm.quantity,
                    onSizeChanged: _vm.selectSize,
                    onQuantityChanged: _vm.adjustQuantity,
                    onAddToCart: _handleAddToCart,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
