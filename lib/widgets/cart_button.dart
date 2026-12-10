import 'package:flutter/material.dart';

import '../routes.dart';
import '../state/cart.dart';

/// AppBar'daki sepet ikonu; sepetteki hizmet sayısını rozet olarak gösterir.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = CartScope.of(context).count;
    return IconButton(
      tooltip: 'Randevu sepeti',
      onPressed: () {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        Navigator.pushNamed(context, Routes.cart);
      },
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}
