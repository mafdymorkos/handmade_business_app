import '../../../app/services/materials_cloud_service.dart';
import '../../../core/database/app_database.dart' as db;

class MaterialsSyncService {
  MaterialsSyncService(
    this._database,
    this._cloud,
  );

  final db.AppDatabase _database;
  final MaterialsCloudService _cloud;

  Future<void> syncNow() async {
    await _pushPendingLocalMaterials();

    try {
      await _pullRemoteMaterials();
    } catch (_) {}

    try {
      await _pushPendingLocalMaterials();
    } catch (_) {}
  }

  Future<void> deleteEverywhere(String id) async {
    await _cloud.deleteMaterial(id);
    await _database.deleteMaterial(id);
  }

  Future<void> _pushPendingLocalMaterials() async {
    final localItems = await _database.getAllMaterialsForSync();

    for (final item in localItems) {
      if (item.syncStatus == 'synced') continue;

      await _cloud.upsertMaterial(
        id: item.id,
        name: item.name,
        type: item.type,
        color: item.color,
        unit: item.unit,
        stock: item.stock,
        minStock: item.minStock,
        createdAt: item.createdAt,
        updatedAt: item.updatedAt,
        createdBy: item.createdBy,
        updatedBy: item.updatedBy,
      );

      await _database.markMaterialSynced(item.id);
    }
  }

  Future<void> _pullRemoteMaterials() async {
    final remoteItems = await _cloud.fetchAllMaterials();

    for (final remote in remoteItems) {
      final local = await _database.getMaterialById(remote.id);

      if (local == null || remote.updatedAt.isAfter(local.updatedAt)) {
        await _database.upsertMaterialFromCloud(
          id: remote.id,
          name: remote.name,
          type: remote.type,
          color: remote.color,
          unit: remote.unit,
          stock: remote.stock,
          minStock: remote.minStock,
          createdAt: remote.createdAt,
          updatedAt: remote.updatedAt,
          createdBy: remote.createdBy,
          updatedBy: remote.updatedBy,
        );
      }
    }
  }
}
