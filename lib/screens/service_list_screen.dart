import 'package:flutter/material.dart';

import '../data/service_repository.dart';
import '../models/category.dart';
import '../models/service.dart';
import '../widgets/cart_button.dart';
import '../widgets/service_card.dart';

/// Hizmet (ürün) listesi: GridView, arama ve kategori filtresi.
/// Ana sayfadan bir kategoriyle gelinirse kategori id'si Route Arguments ile taşınır.
class ServiceListScreen extends StatefulWidget {
  const ServiceListScreen({super.key, this.initialCategory});
  final String? initialCategory;

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  late final Future<List<Service>> _future = ServiceRepository.loadServices();
  late String? _category = widget.initialCategory;
  String _query = '';

  List<Service> _filter(List<Service> all) {
    final q = _query.trim().toLowerCase();
    return all.where((s) {
      final matchesCategory = _category == null || s.category == _category;
      final matchesQuery =
          q.isEmpty ||
          s.name.toLowerCase().contains(q) ||
          s.business.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hizmetler',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: const [CartButton(), SizedBox(width: 4)],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Hizmet veya işletme ara…',
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('Tümü'),
                    selected: _category == null,
                    onSelected: (_) => setState(() => _category = null),
                  ),
                ),
                for (final c in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      avatar: Icon(c.icon, size: 18),
                      label: Text(c.label),
                      selected: _category == c.id,
                      onSelected: (_) => setState(
                        () => _category = _category == c.id ? null : c.id,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Service>>(
              future: _future,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = _filter(snapshot.data!);
                if (items.isEmpty) {
                  return const Center(
                    child: Text('Aramanıza uygun hizmet bulunamadı.'),
                  );
                }
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (_, i) => ServiceCard(service: items[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
