import 'package:handmade_business_app/app/services/pricing_templates_sync_service.dart';
import 'package:handmade_business_app/features/materials/services/materials_sync_service.dart';
import 'package:handmade_business_app/features/orders/services/orders_sync_service.dart';


class GlobalSyncService {
  GlobalSyncService(this._materialsSync, this._ordersSync, this._pricingTemplates);

  final MaterialsSyncService _materialsSync;
  final OrdersSyncService _ordersSync;
  final PricingTemplatesSyncService _pricingTemplates;

  bool _running = false;

  Future<void> syncAll() async {
    if (_running) return;
    _running = true;

    try {
      await _materialsSync.syncNow();
      await _ordersSync.syncNow();
      await _pricingTemplates.syncNow();
    } catch (_) {}

    _running = false;
  }

  void start() {
    Future.doWhile(() async {
      await syncAll();
      await Future.delayed(const Duration(seconds: 5));
      return true;
    });
  }
}