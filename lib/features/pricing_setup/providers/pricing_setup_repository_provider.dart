import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../repositories/pricing_setup_repository.dart';

final pricingSetupRepositoryProvider = Provider<PricingSetupRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return PricingSetupRepository(database);
});