import 'package:flutter/material.dart';

import '../routes.dart';
import '../state/cart.dart';
import '../theme.dart';

/// Randevu sepeti (simülasyon): eklenen hizmetler, toplam ücret ve süre.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cart = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Randevu sepeti',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: cart.items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 56,
                      color: t.colorScheme.outline,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Sepetiniz boş',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Beğendiğiniz hizmetleri sepete ekleyip tek seferde randevu alın.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.tonal(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(200, 48),
                      ),
                      onPressed: () =>
                          Navigator.pushNamed(context, Routes.services),
                      child: const Text('Hizmetlere göz at'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: cart.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final s = cart.items[i];
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        s.image,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      s.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${s.business} · ${formatDuration(s.durationMin)}\n${formatPrice(s.price)}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      tooltip: 'Sepetten çıkar',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => cart.remove(s),
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Color(0x14000000), blurRadius: 12),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${cart.count} hizmet · ${formatDuration(cart.totalMinutes)}',
                          style: t.textTheme.bodyMedium,
                        ),
                        const Spacer(),
                        Text('Toplam ', style: t.textTheme.bodyMedium),
                        Text(
                          formatPrice(cart.total),
                          style: t.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: t.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () async {
                        await showDialog<void>(
                          context: context,
                          builder: (c) => AlertDialog(
                            icon: const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 48,
                            ),
                            title: const Text('Randevu talebiniz alındı'),
                            content: Text(
                              '${cart.count} hizmet için randevu talebi işletmelere iletildi (simülasyon).',
                            ),
                            actions: [
                              FilledButton(
                                onPressed: () => Navigator.pop(c),
                                child: const Text('Tamam'),
                              ),
                            ],
                          ),
                        );
                        cart.clear();
                        if (context.mounted) {
                          Navigator.popUntil(
                            context,
                            ModalRoute.withName(Routes.home),
                          );
                        }
                      },
                      child: const Text('Randevuyu onayla'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
