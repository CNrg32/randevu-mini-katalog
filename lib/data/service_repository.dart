import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/service.dart';

/// JSON simülasyonu: gerçek bir API yerine assets içindeki JSON dosyası okunur.
class ServiceRepository {
  static List<Service>? _cache;

  static Future<List<Service>> loadServices() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/data/services.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    _cache = (json['services'] as List)
        .map((e) => Service.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cache!;
  }
}
