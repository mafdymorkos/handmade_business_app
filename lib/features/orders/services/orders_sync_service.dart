import '../../../app/services/orders_cloud_service.dart';
import '../../../core/database/app_database.dart' as db;

class OrdersSyncService {
  OrdersSyncService(
    this._database,
    this._cloud,
  );

  final db.AppDatabase _database;
  final OrdersCloudService _cloud;

  Future<void> syncNow() async {
    await _pushPendingLocalOrders();

    try {
      await _pullRemoteOrders();
    } catch (_) {}

    try {
      await _pushPendingLocalOrders();
    } catch (_) {}
  }

  Future<void> deleteEverywhere(String id) async {
    await _cloud.deleteOrder(id);
    await _database.deleteOrder(id);
  }

  Future<void> _pushPendingLocalOrders() async {
    final localItems = await _database.getAllOrdersForSync();

    for (final item in localItems) {
      if (item.syncStatus == 'synced') continue;

      await _cloud.upsertOrder(
        id: item.id,
        sourceType: item.sourceType,
        description: item.description,
        notes: item.notes,
        productTypeId: item.productTypeId,
        sizeId: item.sizeId,
        threadTypeId: item.threadTypeId,
        threadCount: item.threadCount,
        selectedAccessoryIdsJson: item.selectedAccessoryIdsJson,
        selectedAdditionIdsJson: item.selectedAdditionIdsJson,
        manualAdjustment: item.manualAdjustment,
        baseCost: item.baseCost,
        finalCost: item.finalCost,
        paymentStatus: item.paymentStatus,
        orderStatus: item.orderStatus,
        createdAt: item.createdAt,
        updatedAt: item.updatedAt,
        createdBy: item.createdBy,
        updatedBy: item.updatedBy,
      );

      await _database.markOrderSynced(item.id);
    }
  }

  Future<void> _pullRemoteOrders() async {
    final remoteItems = await _cloud.fetchAllOrders();

    for (final remote in remoteItems) {
      final local = await _database.getOrderById(remote.id);

      if (local == null || remote.updatedAt.isAfter(local.updatedAt)) {
        await _database.upsertOrderFromCloud(
          id: remote.id,
          sourceType: remote.sourceType,
          description: remote.description,
          notes: remote.notes,
          productTypeId: remote.productTypeId,
          sizeId: remote.sizeId,
          threadTypeId: remote.threadTypeId,
          threadCount: remote.threadCount,
          selectedAccessoryIdsJson: remote.selectedAccessoryIdsJson,
          selectedAdditionIdsJson: remote.selectedAdditionIdsJson,
          manualAdjustment: remote.manualAdjustment,
          baseCost: remote.baseCost,
          finalCost: remote.finalCost,
          paymentStatus: remote.paymentStatus,
          orderStatus: remote.orderStatus,
          createdAt: remote.createdAt,
          updatedAt: remote.updatedAt,
          createdBy: remote.createdBy,
          updatedBy: remote.updatedBy,
        );
      }
    }
  }
}