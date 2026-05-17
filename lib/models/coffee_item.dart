import 'package:flutter/material.dart';

enum CoffeeSize {
  small('Piccolo', '6 fl oz', 0.80),
  medium('Medio', '10 fl oz', 1.00),
  large('Grande', '14 fl oz', 1.30);

  const CoffeeSize(this.label, this.volume, this.multiplier);

  final String label;
  final String volume;
  final double multiplier;
}

class CoffeeItem {
  const CoffeeItem({
    required this.name,
    required this.roast,
    required this.origin,
    required this.imagePath,
    required this.tagline,
    required this.flavourNotes,
    required this.basePrice,
    required this.rating,
    required this.reviewCount,
    required this.calories,
    required this.accentColor,
    required this.darkColor,
    required this.midColor,
    required this.badge,
  });

  final String name;
  final String roast;
  final String origin;
  final String imagePath;
  final String tagline;
  final List<String> flavourNotes;
  final double basePrice;
  final double rating;
  final int reviewCount;
  final int calories;
  final Color accentColor;
  final Color darkColor;
  final Color midColor;
  final String badge;

  double priceFor(CoffeeSize size) => double.parse((basePrice * size.multiplier).toStringAsFixed(2));

  static String fmtCount(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';

  static const List<CoffeeItem> catalogue = [
    CoffeeItem(
      name: 'Dark Mocha',
      roast: 'Dark Roast',
      origin: 'Yirgacheffe, Ethiopia',
      imagePath: 'assets/images/mocha.png',
      tagline: 'Decadent chocolate meets bright espresso.',
      flavourNotes: ['Dark Chocolate', 'Caramel', 'Toasted Walnut'],
      basePrice: 4.80,
      rating: 4.8,
      reviewCount: 2341,
      calories: 210,
      accentColor: Color(0xFFE8A956),
      darkColor: Color(0xFF100804),
      midColor: Color(0xFF5C3218),
      badge: 'Fan Favourite',
    ),
    CoffeeItem(
      name: 'Ristretto',
      roast: 'Extra Dark Roast',
      origin: 'Huila, Colombia',
      imagePath: 'assets/images/espresso.png',
      tagline: 'Concentrated intensity in every drop.',
      flavourNotes: ['Dark Cherry', 'Bitter Cocoa', 'Smoky Cedar'],
      basePrice: 3.60,
      rating: 4.9,
      reviewCount: 3872,
      calories: 15,
      accentColor: Color(0xFFD4724A),
      darkColor: Color(0xFF0C0604),
      midColor: Color(0xFF4A2215),
      badge: 'Best Seller',
    ),
    CoffeeItem(
      name: 'Oat Latte',
      roast: 'Medium Roast',
      origin: 'Santos, Brazil',
      imagePath: 'assets/images/latte.png',
      tagline: 'Silky oat milk, perfectly steamed.',
      flavourNotes: ['Vanilla Cream', 'Brown Sugar', 'Almond'],
      basePrice: 5.20,
      rating: 4.7,
      reviewCount: 1654,
      calories: 190,
      accentColor: Color(0xFF7DBFD8),
      darkColor: Color(0xFF100C0A),
      midColor: Color(0xFF6A5042),
      badge: 'New Arrival',
    ),
  ];
}
