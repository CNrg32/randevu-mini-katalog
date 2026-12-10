import 'package:flutter/material.dart';

import '../models/service.dart';

/// Randevu sepeti (simülasyon). Ek paket kullanmadan ChangeNotifier + InheritedNotifier ile paylaşılır.
class Cart extends ChangeNotifier {
  final List<Service> _items = [];

  List<Service> get items => List.unmodifiable(_items);
  int get count => _items.length;
  double get total => _items.fold(0, (sum, s) => sum + s.price);
  int get totalMinutes => _items.fold(0, (sum, s) => sum + s.durationMin);

  bool contains(Service s) => _items.any((e) => e.id == s.id);

  void add(Service s) {
    if (contains(s)) return;
    _items.add(s);
    notifyListeners();
  }

  void remove(Service s) {
    _items.removeWhere((e) => e.id == s.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

class CartScope extends InheritedNotifier<Cart> {
  const CartScope({super.key, required Cart cart, required super.child})
    : super(notifier: cart);

  static Cart of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CartScope>()!.notifier!;
}
