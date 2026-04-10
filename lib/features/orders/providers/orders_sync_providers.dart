import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/services/orders_cloud_service.dart';
import '../../../core/database/database_providers.dart';
import '../services/orders_sync_service.dart';

final ordersCloudServiceProvider = Provider<OrdersCloudService>((ref) {
  return OrdersCloudService();
});

final ordersSyncServiceProvider = Provider<OrdersSyncService>((ref) {
  final database = ref.read(appDatabaseProvider);
  final cloud = ref.read(ordersCloudServiceProvider);
  return OrdersSyncService(database, cloud);
});