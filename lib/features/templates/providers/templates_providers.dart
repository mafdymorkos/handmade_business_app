import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/template_view.dart';
import 'templates_repository_provider.dart';

final templatesSearchQueryProvider = StateProvider<String>((ref) => '');

final templateViewsProvider = StreamProvider<List<TemplateView>>((ref) {
  final repository = ref.read(templatesRepositoryProvider);
  return repository.watchTemplateViews();
});

final filteredTemplateViewsProvider = Provider<AsyncValue<List<TemplateView>>>((ref) {
  final templatesAsync = ref.watch(templateViewsProvider);
  final query = ref.watch(templatesSearchQueryProvider).trim().toLowerCase();

  return templatesAsync.whenData((items) {
    if (query.isEmpty) return items;

    return items.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.productTypeName.toLowerCase().contains(query) ||
          item.sizeName.toLowerCase().contains(query) ||
          item.threadTypeName.toLowerCase().contains(query) ||
          item.notes.toLowerCase().contains(query);
    }).toList();
  });
});