import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../models/coffee_item.dart';

class CoffeeSelectionViewModel extends ChangeNotifier {
  final PageController pageController = PageController(viewportFraction: 0.74);

  int _currentIndex = 0;
  CoffeeSize _selectedSize = CoffeeSize.medium;
  bool _isFavourite = false;
  int _quantity = 1;

  int get currentIndex => _currentIndex;
  CoffeeSize get selectedSize => _selectedSize;
  bool get isFavourite => _isFavourite;
  int get quantity => _quantity;
  CoffeeItem get currentItem => CoffeeItem.catalogue[_currentIndex];

  double get unitPrice => currentItem.priceFor(_selectedSize);
  double get totalPrice => unitPrice * _quantity;

  void onPageChanged(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void toggleFavourite() {
    HapticFeedback.lightImpact();
    _isFavourite = !_isFavourite;
    notifyListeners();
  }

  void selectSize(CoffeeSize size) {
    HapticFeedback.selectionClick();
    _selectedSize = size;
    notifyListeners();
  }

  void adjustQuantity(int delta) {
    final next = _quantity + delta;
    if (next < 1 || next > 9) return;
    HapticFeedback.selectionClick();
    _quantity = next;
    notifyListeners();
  }

  CartSnapshot addToCart() {
    HapticFeedback.mediumImpact();
    return CartSnapshot(item: currentItem, size: _selectedSize, qty: _quantity, total: totalPrice);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

class CartSnapshot {
  const CartSnapshot({required this.item, required this.size, required this.qty, required this.total});

  final CoffeeItem item;
  final CoffeeSize size;
  final int qty;
  final double total;
}
