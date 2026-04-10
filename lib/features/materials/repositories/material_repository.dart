import '../../../core/database/app_database.dart';
import '../models/material_view.dart';

class MaterialsRepository {
  MaterialsRepository(this._database);

  final AppDatabase _database;

  Stream<List<MaterialView>> watchMaterials() {
    return _database.watchAllMaterials().map(
          (rows) => rows
              .map(
                (row) => MaterialView(
                  id: row.id,
                  name: row.name,
                  type: row.type,
                  color: row.color,
                  unit: row.unit,
                  stock: row.stock,
                  minStock: row.minStock,
                  createdAt: row.createdAt,
                  updatedAt: row.updatedAt,
                  createdBy: row.createdBy,
                  updatedBy: row.updatedBy,
                ),
              )
              .toList(),
        );
  }

  Future<void> addMaterial({
    required String name,
    required String type,
    String? color,
    required String unit,
    required double stock,
    required double minStock,
  }) {
    return _database.addMaterial(
      name: name,
      type: type,
      color: color,
      unit: unit,
      stock: stock,
      minStock: minStock,
    );
  }

  Future<void> updateMaterial({
    required String id,
    required String name,
    required String type,
    String? color,
    required String unit,
    required double stock,
    required double minStock,
  }) {
    return _database.updateMaterial(
      id: id,
      name: name,
      type: type,
      color: color,
      unit: unit,
      stock: stock,
      minStock: minStock,
    );
  }

  Future<void> deleteMaterial(String id) {
    return _database.deleteMaterial(id);
  }

  Future<void> setMaterialStock({
    required String id,
    required double stock,
  }) {
    return _database.setMaterialStock(
      id: id,
      stock: stock,
    );
  }

  Future<void> increaseMaterialStock({
    required String id,
    required double amount,
  }) {
    return _database.increaseMaterialStock(
      id: id,
      amount: amount,
    );
  }

  Future<void> decreaseMaterialStock({
    required String id,
    required double amount,
  }) {
    return _database.decreaseMaterialStock(
      id: id,
      amount: amount,
    );
  }
}