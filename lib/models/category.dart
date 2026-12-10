import 'package:flutter/material.dart';

class Category {
  const Category(this.id, this.label, this.icon);
  final String id;
  final String label;
  final IconData icon;
}

const categories = [
  Category('berber', 'Berber', Icons.content_cut),
  Category('kuafor', 'Kuaför', Icons.face_retouching_natural),
  Category('guzellik', 'Güzellik', Icons.brush_outlined),
  Category('restoran', 'Restoran', Icons.restaurant),
  Category('internet_cafe', 'Net Cafe', Icons.sports_esports),
  Category('spa', 'Spa', Icons.spa_outlined),
];

Category categoryById(String id) => categories.firstWhere(
  (c) => c.id == id,
  orElse: () => const Category('diger', 'Diğer', Icons.storefront),
);
