import '../../features/materials/services/materials_sync_service.dart';
import '../../features/orders/services/orders_sync_service.dart';

class AppSyncService {
  AppSyncService({
    required MaterialsSyncService materialsSyncService,
    required OrdersSyncService ordersSyncService,
  })  : _materialsSyncService = materialsSyncService,
        _ordersSyncService = ordersSyncService;

  final MaterialsSyncService _materialsSyncService;
  final OrdersSyncService _ordersSyncService;

  Future<void> syncAll() async {
    await _materialsSyncService.syncNow();
    await _ordersSyncService.syncNow();
  }
}