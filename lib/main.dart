import 'package:flutter/material.dart';

import 'models/service.dart';
import 'routes.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/service_detail_screen.dart';
import 'screens/service_list_screen.dart';
import 'state/cart.dart';
import 'theme.dart';

void main() {
  runApp(const RandevuKatalogApp());
}

class RandevuKatalogApp extends StatefulWidget {
  const RandevuKatalogApp({super.key});

  @override
  State<RandevuKatalogApp> createState() => _RandevuKatalogAppState();
}

class _RandevuKatalogAppState extends State<RandevuKatalogApp> {
  final _cart = Cart();

  @override
  void dispose() {
    _cart.dispose();
    super.dispose();
  }

  /// Named Routes + Route Arguments: argüman gerektiren sayfalar burada kurulur.
  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      Routes.home => const HomeScreen(),
      Routes.services => ServiceListScreen(
        initialCategory: settings.arguments as String?,
      ),
      Routes.detail => ServiceDetailScreen(
        service: settings.arguments as Service,
      ),
      Routes.cart => const CartScreen(),
      _ => const HomeScreen(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }

  @override
  Widget build(BuildContext context) {
    return CartScope(
      cart: _cart,
      child: MaterialApp(
        title: 'Randevu Mini Katalog',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        initialRoute: Routes.home,
        onGenerateRoute: _onGenerateRoute,
      ),
    );
  }
}
