import 'package:flutter/material.dart';

/// One entry in the catalog. You may change the fields and the data,
/// but keep at least 10 items and keep them in a Dart List of objects.
class CatalogItem {
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;

  const CatalogItem({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
  });
}

const List<CatalogItem> sampleItems = [
  CatalogItem(title: 'Espresso', subtitle: 'Strong and small', price: 8.0, icon: Icons.coffee),
  CatalogItem(title: 'Latte', subtitle: 'Milky coffee', price: 12.0, icon: Icons.local_cafe),
  CatalogItem(title: 'Karak Tea', subtitle: 'Spiced milk tea', price: 5.0, icon: Icons.emoji_food_beverage),
  CatalogItem(title: 'Chicken Sandwich', subtitle: 'Grilled, with salad', price: 18.0, icon: Icons.lunch_dining),
  CatalogItem(title: 'Croissant', subtitle: 'Fresh and buttery', price: 9.0, icon: Icons.bakery_dining),
  CatalogItem(title: 'Chocolate Cake', subtitle: 'One slice', price: 14.0, icon: Icons.cake),
  CatalogItem(title: 'Ice Cream', subtitle: 'Two scoops', price: 10.0, icon: Icons.icecream),
  CatalogItem(title: 'Noodle Bowl', subtitle: 'Hot and spicy', price: 22.0, icon: Icons.ramen_dining),
  CatalogItem(title: 'Pizza Slice', subtitle: 'Margherita', price: 11.0, icon: Icons.local_pizza),
  CatalogItem(title: 'Fish Plate', subtitle: 'With rice', price: 28.0, icon: Icons.set_meal),
];
