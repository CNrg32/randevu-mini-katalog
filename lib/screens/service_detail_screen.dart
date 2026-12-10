import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/service.dart';
import '../routes.dart';
import '../state/cart.dart';
import '../theme.dart';
import '../widgets/cart_button.dart';

/// Hizmet detayı. Hizmet nesnesi liste ekranından Route Arguments ile gelir.
class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key, required this.service});
  final Service service;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cart = CartScope.of(context);
    final inCart = cart.contains(service);
    final category = categoryById(service.category);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          service.business,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: const [CartButton(), SizedBox(width: 4)],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: AspectRatio(
              aspectRatio: 16 / 11,
              child: Hero(
                tag: 'service-${service.id}',
                child: Image.asset(service.image, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Chip(
                avatar: Icon(category.icon, size: 18),
                label: Text(category.label),
                visualDensity: VisualDensity.compact,
              ),
              const Spacer(),
              const Icon(Icons.star_rounded, color: Color(0xFFFBBC04)),
              Text(
                ' ${service.rating.toStringAsFixed(1)}',
                style: t.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                ' (${service.reviewCount} yorum)',
                style: t.textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            service.name,
            style: t.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.place_outlined,
                size: 18,
                color: t.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Text(
                '${service.business} · ${service.location}',
                style: t.textTheme.bodyMedium?.copyWith(
                  color: t.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _InfoTile(
                icon: Icons.payments_outlined,
                label: 'Ücret',
                value: formatPrice(service.price),
              ),
              const SizedBox(width: 12),
              _InfoTile(
                icon: Icons.schedule,
                label: 'Süre',
                value: formatDuration(service.durationMin),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Açıklama',
            style: t.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            service.description,
            style: t.textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in service.features)
                Chip(
                  avatar: const Icon(Icons.check, size: 16),
                  label: Text(f),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: inCart
              ? OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  onPressed: () => Navigator.pushNamed(context, Routes.cart),
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Sepette · Sepete git'),
                )
              : FilledButton.icon(
                  onPressed: () {
                    cart.add(service);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            '${service.name} randevu sepetine eklendi',
                          ),
                          duration: const Duration(seconds: 2),
                          persist: false,
                          action: SnackBarAction(
                            label: 'Sepet',
                            onPressed: () =>
                                Navigator.pushNamed(context, Routes.cart),
                          ),
                        ),
                      );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Randevu sepetine ekle'),
                ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: t.colorScheme.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: t.textTheme.bodySmall),
                  Text(
                    value,
                    style: t.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
