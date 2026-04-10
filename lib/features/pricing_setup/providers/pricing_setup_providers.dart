import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pricing_setup_repository_provider.dart';

final pricingSetupProductTypesProvider = StreamProvider((ref) {
  final repository = ref.read(pricingSetupRepositoryProvider);
  return repository.watchProductTypes();
});

final pricingSetupSizesProvider = StreamProvider((ref) {
  final repository = ref.read(pricingSetupRepositoryProvider);
  return repository.watchSizes();
});

final pricingSetupThreadTypesProvider = StreamProvider((ref) {
  final repository = ref.read(pricingSetupRepositoryProvider);
  return repository.watchThreadTypes();
});

final pricingSetupAccessoriesProvider = StreamProvider((ref) {
  final repository = ref.read(pricingSetupRepositoryProvider);
  return repository.watchAccessories();
});

final pricingSetupAdditionsProvider = StreamProvider((ref) {
  final repository = ref.read(pricingSetupRepositoryProvider);
  return repository.watchAdditions();
});

final pricingSetupBasePricesProvider = StreamProvider((ref) {
  final repository = ref.read(pricingSetupRepositoryProvider);
  return repository.watchBasePrices();
});