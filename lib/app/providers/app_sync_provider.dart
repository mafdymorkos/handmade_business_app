import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/materials/providers/materials_sync_providers.dart';
import '../../features/orders/providers/orders_sync_providers.dart';
import '../services/app_sync_service.dart';

final appSyncingProvider = StateProvider<bool>((ref) => false);

final appSyncServiceProvider = Provider<AppSyncService>((ref) {
  return AppSyncService(
    materialsSyncService: ref.read(materialsSyncServiceProvider),
    ordersSyncService: ref.read(ordersSyncServiceProvider),
  );
});