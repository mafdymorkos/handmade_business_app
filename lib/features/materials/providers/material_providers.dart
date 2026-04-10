import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/features/materials/providers/material_repository_provider.dart';

import '../models/material_view.dart';

final materialsSearchQueryProvider = StateProvider<String>((ref) => '');
final materialsFilterProvider = StateProvider<String>((ref) => 'all');

final materialsProvider = StreamProvider<List<MaterialView>>((ref) {
  final repository = ref.read(materialsRepositoryProvider);
  return repository.watchMaterials();
});

final filteredMaterialsProvider = Provider<AsyncValue<List<MaterialView>>>((ref) {
  final materialsAsync = ref.watch(materialsProvider);
  final query = ref.watch(materialsSearchQueryProvider).trim().toLowerCase();
  final filter = ref.watch(materialsFilterProvider);

  return materialsAsync.whenData((items) {
    return items.where((item) {
      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.type.toLowerCase().contains(query) ||
          (item.color?.toLowerCase().contains(query) ?? false) ||
          item.unit.toLowerCase().contains(query);

      final matchesFilter = switch (filter) {
        'low_stock' => item.isLowStock,
        'out_of_stock' => item.isOutOfStock,
        _ => true,
      };

      return matchesQuery && matchesFilter;
    }).toList();
  });
});

final shortagesSummaryProvider = Provider<AsyncValue<({
  int lowStockCount,
  int outOfStockCount,
})>>((ref) {
  final materialsAsync = ref.watch(materialsProvider);

  return materialsAsync.whenData((items) {
    final lowStock = items.where((e) => e.isLowStock).length;
    final outOfStock = items.where((e) => e.isOutOfStock).length;

    return (
      lowStockCount: lowStock,
      outOfStockCount: outOfStock,
    );
  });
});