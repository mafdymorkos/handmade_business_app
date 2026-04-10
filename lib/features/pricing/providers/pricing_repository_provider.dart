import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../repositories/pricing_repository.dart';

final pricingRepositoryProvider = Provider<PricingRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return PricingRepository(database);
});