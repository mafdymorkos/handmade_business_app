import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:handmade_business_app/app/services/current_user_profile.dart';
import 'package:handmade_business_app/core/tables/table_mixins.dart';

import '../tables/accessories_table.dart';
import '../tables/additions_table.dart';
import '../tables/base_prices_table.dart';
import '../tables/materials_table.dart';
import '../tables/orders_table.dart';
import '../tables/product_types_table.dart';
import '../tables/sizes_table.dart';
import '../tables/templates_table.dart';
import '../tables/thread_types_table.dart';

part 'app_database.g.dart';

const String kLocalActor = 'local_user';

@DriftDatabase(
  tables: [
    ProductTypes,
    Sizes,
    ThreadTypes,
    BasePrices,
    Accessories,
    Additions,
    Templates,
    Orders,
    Materials,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(
          executor ??
              driftDatabase(
                name: 'handmade_business',
                native: const DriftNativeOptions(),
              ),
        );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {},
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<void> seedStarterData() async {
    final hasData = await select(productTypes).getSingleOrNull();
    if (hasData != null) return;

    await into(productTypes).insert(
      ProductTypesCompanion.insert(
        name: 'Bag',
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );

    await into(productTypes).insert(
      ProductTypesCompanion.insert(
        name: 'Curtain',
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );

    await into(productTypes).insert(
      ProductTypesCompanion.insert(
        name: 'Accessory',
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<List<ProductType>> getAllProductTypes() {
    return select(productTypes).get();
  }

  Future<List<Size>> getAllSizes() {
    return select(sizes).get();
  }

  Future<List<ThreadType>> getAllThreadTypes() {
    return select(threadTypes).get();
  }

  Future<List<Accessory>> getAllAccessories() {
    return select(accessories).get();
  }

  Future<List<Addition>> getAllAdditions() {
    return select(additions).get();
  }

  Future<List<Material>> getAllMaterials() {
    return select(materials).get();
  }

  Stream<List<ProductType>> watchProductTypes() {
    final query = select(productTypes)
      ..orderBy([(t) => OrderingTerm(expression: t.name)]);
    return query.watch();
  }

  Stream<List<Size>> watchSizes() {
    final query = select(sizes)
      ..orderBy([(t) => OrderingTerm(expression: t.name)]);
    return query.watch();
  }

  Stream<List<ThreadType>> watchThreadTypes() {
    final query = select(threadTypes)
      ..orderBy([(t) => OrderingTerm(expression: t.name)]);
    return query.watch();
  }

  Stream<List<Accessory>> watchAccessories() {
    final query = select(accessories)
      ..orderBy([
        (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
      ]);
    return query.watch();
  }

  Stream<List<Addition>> watchAdditions() {
    final query = select(additions)
      ..orderBy([
        (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
      ]);
    return query.watch();
  }

  Stream<List<Order>> watchAllOrders() {
    final query = select(orders)
      ..orderBy([
        (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
      ]);
    return query.watch();
  }

  Stream<List<Material>> watchAllMaterials() {
    final query = select(materials)
      ..orderBy([
        (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
      ]);
    return query.watch();
  }

  Stream<List<Template>> watchAllTemplates() {
    final query = select(templates)
      ..orderBy([
        (t) => OrderingTerm(expression: t.updatedAt, mode: OrderingMode.desc),
      ]);
    return query.watch();
  }

  Future<void> addProductType(String name) async {
    await into(productTypes).insert(
      ProductTypesCompanion.insert(
        name: name,
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> updateProductType({
    required String id,
    required String name,
  }) async {
    await (update(productTypes)..where((tbl) => tbl.id.equals(id))).write(
      ProductTypesCompanion(
        name: Value(name),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> deleteProductType(String id) async {
    await (delete(productTypes)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> addSize(String name) async {
    await into(sizes).insert(
      SizesCompanion.insert(
        name: name,
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> updateSize({
    required String id,
    required String name,
  }) async {
    await (update(sizes)..where((tbl) => tbl.id.equals(id))).write(
      SizesCompanion(
        name: Value(name),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> deleteSize(String id) async {
    await (delete(sizes)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> addThreadType(String name) async {
    await into(threadTypes).insert(
      ThreadTypesCompanion.insert(
        name: name,
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> updateThreadType({
    required String id,
    required String name,
  }) async {
    await (update(threadTypes)..where((tbl) => tbl.id.equals(id))).write(
      ThreadTypesCompanion(
        name: Value(name),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> deleteThreadType(String id) async {
    await (delete(threadTypes)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> addAccessory({
    required String name,
    required double price,
    String? productTypeId,
  }) async {
    await into(accessories).insert(
      AccessoriesCompanion.insert(
        name: name,
        price: price,
        productTypeId: Value(productTypeId),
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> updateAccessory({
    required String id,
    required String name,
    required double price,
    String? productTypeId,
  }) async {
    await (update(accessories)..where((tbl) => tbl.id.equals(id))).write(
      AccessoriesCompanion(
        name: Value(name),
        price: Value(price),
        productTypeId: Value(productTypeId),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> deleteAccessory(String id) async {
    await (delete(accessories)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> addAddition({
    required String name,
    required double price,
    String? productTypeId,
  }) async {
    await into(additions).insert(
      AdditionsCompanion.insert(
        name: name,
        price: price,
        productTypeId: Value(productTypeId),
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> updateAddition({
    required String id,
    required String name,
    required double price,
    String? productTypeId,
  }) async {
    await (update(additions)..where((tbl) => tbl.id.equals(id))).write(
      AdditionsCompanion(
        name: Value(name),
        price: Value(price),
        productTypeId: Value(productTypeId),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> deleteAddition(String id) async {
    await (delete(additions)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> saveBasePrice({
    String? id,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required double baseCost,
  }) async {
    if (id != null) {
      await (update(basePrices)..where((tbl) => tbl.id.equals(id))).write(
        BasePricesCompanion(
          productTypeId: Value(productTypeId),
          sizeId: Value(sizeId),
          threadTypeId: Value(threadTypeId),
          baseCost: Value(baseCost),
          updatedAt: Value(DateTime.now()),
          updatedBy: Value(CurrentUserProfile.actorName),
        ),
      );
      return;
    }

    final existing = await (select(basePrices)
          ..where((tbl) =>
              tbl.productTypeId.equals(productTypeId) &
              tbl.sizeId.equals(sizeId) &
              tbl.threadTypeId.equals(threadTypeId)))
        .getSingleOrNull();

    if (existing == null) {
      await into(basePrices).insert(
        BasePricesCompanion.insert(
          productTypeId: productTypeId,
          sizeId: sizeId,
          threadTypeId: threadTypeId,
          baseCost: baseCost,
          createdBy: Value(CurrentUserProfile.actorName),
          updatedBy: Value(CurrentUserProfile.actorName),
        ),
      );
      return;
    }

    await (update(basePrices)..where((tbl) => tbl.id.equals(existing.id)))
        .write(
      BasePricesCompanion(
        baseCost: Value(baseCost),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> deleteBasePrice(String id) async {
    await (delete(basePrices)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<double?> getBaseCostForCombination({
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
  }) async {
    final row = await (select(basePrices)
          ..where((tbl) =>
              tbl.productTypeId.equals(productTypeId) &
              tbl.sizeId.equals(sizeId) &
              tbl.threadTypeId.equals(threadTypeId)))
        .getSingleOrNull();

    return row?.baseCost;
  }

  Future<Template?> getTemplateById(String templateId) {
    return (select(templates)..where((tbl) => tbl.id.equals(templateId)))
        .getSingleOrNull();
  }

  Future<void> insertTemplateFromPricing({
    required String name,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required int threadCount,
    required List<String> selectedAccessoryIds,
    required List<String> selectedAdditionIds,
    required double manualAdjustment,
    required String notes,
    required double finalCost,
  }) async {
    await into(templates).insert(
      TemplatesCompanion.insert(
        name: name,
        productTypeId: productTypeId,
        sizeId: sizeId,
        threadTypeId: threadTypeId,
        threadCount: Value(threadCount),
        selectedAccessoryIdsJson: Value(jsonEncode(selectedAccessoryIds)),
        selectedAdditionIdsJson: Value(jsonEncode(selectedAdditionIds)),
        manualAdjustment: Value(manualAdjustment),
        notes: Value(notes),
        finalCost: finalCost,
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> insertOrderFromPricing({
    required String description,
    required String notes,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required int threadCount,
    required List<String> selectedAccessoryIds,
    required List<String> selectedAdditionIds,
    required double manualAdjustment,
    required double baseCost,
    required double finalCost,
  }) async {
    await into(orders).insert(
      OrdersCompanion.insert(
        sourceType: 'pricing',
        description: description,
        notes: Value(notes),
        productTypeId: Value(productTypeId),
        sizeId: Value(sizeId),
        threadTypeId: Value(threadTypeId),
        threadCount: Value(threadCount),
        selectedAccessoryIdsJson: Value(jsonEncode(selectedAccessoryIds)),
        selectedAdditionIdsJson: Value(jsonEncode(selectedAdditionIds)),
        manualAdjustment: Value(manualAdjustment),
        baseCost: Value(baseCost),
        finalCost: Value(finalCost),
        paymentStatus: const Value('not_paid'),
        orderStatus: const Value('new'),
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> insertOrderFromTemplate({
    required String templateId,
  }) async {
    final template = await getTemplateById(templateId);
    if (template == null) {
      throw Exception('Template not found');
    }

    await into(orders).insert(
      OrdersCompanion.insert(
        sourceType: 'template',
        description: template.name,
        notes: Value(template.notes),
        productTypeId: Value(template.productTypeId),
        sizeId: Value(template.sizeId),
        threadTypeId: Value(template.threadTypeId),
        threadCount: Value(template.threadCount),
        selectedAccessoryIdsJson: Value(template.selectedAccessoryIdsJson),
        selectedAdditionIdsJson: Value(template.selectedAdditionIdsJson),
        manualAdjustment: Value(template.manualAdjustment),
        baseCost: const Value(null),
        finalCost: Value(template.finalCost),
        paymentStatus: const Value('not_paid'),
        orderStatus: const Value('new'),
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> insertManualOrder({
    required String description,
    required String notes,
    required double? finalCost,
    required String paymentStatus,
    required String orderStatus,
  }) async {
    await into(orders).insert(
      OrdersCompanion.insert(
        sourceType: 'manual',
        description: description,
        notes: Value(notes),
        productTypeId: const Value(null),
        sizeId: const Value(null),
        threadTypeId: const Value(null),
        threadCount: const Value(null),
        selectedAccessoryIdsJson: const Value(null),
        selectedAdditionIdsJson: const Value(null),
        manualAdjustment: const Value(null),
        baseCost: const Value(null),
        finalCost: Value(finalCost),
        paymentStatus: Value(paymentStatus),
        orderStatus: Value(orderStatus),
        createdBy: Value(CurrentUserProfile.actorName),
        updatedBy: Value(CurrentUserProfile.actorName),
      ),
    );
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String orderStatus,
  }) async {
    await (update(orders)..where((tbl) => tbl.id.equals(orderId))).write(
      OrdersCompanion(
        orderStatus: Value(orderStatus),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
        syncStatus: const Value('local_only'),
      ),
    );
  }

  Future<void> updatePaymentStatus({
    required String orderId,
    required String paymentStatus,
  }) async {
    await (update(orders)..where((tbl) => tbl.id.equals(orderId))).write(
      OrdersCompanion(
        paymentStatus: Value(paymentStatus),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
        syncStatus: const Value('local_only'),
      ),
    );
  }

  Future<void> updateOrder({
    required String orderId,
    required String description,
    required String notes,
    String? productTypeId,
    String? sizeId,
    String? threadTypeId,
    int? threadCount,
    List<String>? selectedAccessoryIds,
    List<String>? selectedAdditionIds,
    double? manualAdjustment,
    double? baseCost,
    double? finalCost,
    required String paymentStatus,
    required String orderStatus,
  }) async {
    await (update(orders)..where((tbl) => tbl.id.equals(orderId))).write(
      OrdersCompanion(
        description: Value(description),
        notes: Value(notes),
        productTypeId: Value(productTypeId),
        sizeId: Value(sizeId),
        threadTypeId: Value(threadTypeId),
        threadCount: Value(threadCount),
        selectedAccessoryIdsJson: Value(
          selectedAccessoryIds == null
              ? null
              : jsonEncode(selectedAccessoryIds),
        ),
        selectedAdditionIdsJson: Value(
          selectedAdditionIds == null ? null : jsonEncode(selectedAdditionIds),
        ),
        manualAdjustment: Value(manualAdjustment),
        baseCost: Value(baseCost),
        finalCost: Value(finalCost),
        paymentStatus: Value(paymentStatus),
        orderStatus: Value(orderStatus),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
        syncStatus: const Value('local_only'),
      ),
    );
  }

  Future<void> deleteOrder(String orderId) async {
    await (delete(orders)..where((tbl) => tbl.id.equals(orderId))).go();
  }

  Future<void> addMaterial({
    String? id,
    required String name,
    required String type,
    String? color,
    required String unit,
    required double stock,
    required double minStock,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    String syncStatus = 'local_only',
  }) async {
    await into(materials).insert(
      MaterialsCompanion(
        id: Value(id ?? generateAppId()),
        name: Value(name),
        type: Value(type),
        color: Value(color),
        unit: Value(unit),
        stock: Value(stock),
        minStock: Value(minStock),
        createdAt: Value(createdAt ?? DateTime.now()),
        updatedAt: Value(updatedAt ?? DateTime.now()),
        createdBy: Value(createdBy ?? kLocalActor),
        updatedBy: Value(updatedBy ?? kLocalActor),
        syncStatus: Value(syncStatus),
      ),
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
  }) async {
    await (update(materials)..where((tbl) => tbl.id.equals(id))).write(
      MaterialsCompanion(
        name: Value(name),
        type: Value(type),
        color: Value(color),
        unit: Value(unit),
        stock: Value(stock),
        minStock: Value(minStock),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
        syncStatus: const Value('local_only'),
      ),
    );
  }

  Future<void> deleteMaterial(String id) async {
    await (delete(materials)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> setMaterialStock({
    required String id,
    required double stock,
  }) async {
    await (update(materials)..where((tbl) => tbl.id.equals(id))).write(
      MaterialsCompanion(
        stock: Value(stock),
        updatedAt: Value(DateTime.now()),
        updatedBy: Value(CurrentUserProfile.actorName),
        syncStatus: const Value('local_only'),
      ),
    );
  }

  Future<void> increaseMaterialStock({
    required String id,
    required double amount,
  }) async {
    final current = await (select(materials)..where((tbl) => tbl.id.equals(id)))
        .getSingle();

    await setMaterialStock(id: id, stock: current.stock + amount);
  }

  Future<void> decreaseMaterialStock({
    required String id,
    required double amount,
  }) async {
    final current = await (select(materials)..where((tbl) => tbl.id.equals(id)))
        .getSingle();

    final nextValue = current.stock - amount;
    await setMaterialStock(id: id, stock: nextValue < 0 ? 0 : nextValue);
  }

  Future<List<Material>> getAllMaterialsForSync() {
    return select(materials).get();
  }

  Future<Material?> getMaterialById(String id) {
    return (select(materials)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> markMaterialSynced(String id) async {
    await (update(materials)..where((tbl) => tbl.id.equals(id))).write(
      MaterialsCompanion(
        syncStatus: const Value('synced'),
      ),
    );
  }

  Future<void> upsertMaterialFromCloud({
    required String id,
    required String name,
    required String type,
    String? color,
    required String unit,
    required double stock,
    required double minStock,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? createdBy,
    String? updatedBy,
  }) async {
    await into(materials).insertOnConflictUpdate(
      MaterialsCompanion(
        id: Value(id),
        name: Value(name),
        type: Value(type),
        color: Value(color),
        unit: Value(unit),
        stock: Value(stock),
        minStock: Value(minStock),
        createdAt: Value(createdAt),
        updatedAt: Value(updatedAt),
        createdBy: Value(createdBy),
        updatedBy: Value(updatedBy),
        syncStatus: const Value('synced'),
      ),
    );
  }

  Future<List<Order>> getAllOrdersForSync() {
    return select(orders).get();
  }

  Future<Order?> getOrderById(String id) {
    return (select(orders)..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<void> markOrderSynced(String id) async {
    await (update(orders)..where((tbl) => tbl.id.equals(id))).write(
      OrdersCompanion(
        syncStatus: const Value('synced'),
      ),
    );
  }

  Future<void> upsertOrderFromCloud({
    required String id,
    required String sourceType,
    required String description,
    required String notes,
    required String? productTypeId,
    required String? sizeId,
    required String? threadTypeId,
    required int? threadCount,
    required String? selectedAccessoryIdsJson,
    required String? selectedAdditionIdsJson,
    required double? manualAdjustment,
    required double? baseCost,
    required double? finalCost,
    required String paymentStatus,
    required String orderStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String? createdBy,
    required String? updatedBy,
  }) async {
    await into(orders).insertOnConflictUpdate(
      OrdersCompanion(
        id: Value(id),
        sourceType: Value(sourceType),
        description: Value(description),
        notes: Value(notes),
        productTypeId: Value(productTypeId),
        sizeId: Value(sizeId),
        threadTypeId: Value(threadTypeId),
        threadCount: Value(threadCount),
        selectedAccessoryIdsJson: Value(selectedAccessoryIdsJson),
        selectedAdditionIdsJson: Value(selectedAdditionIdsJson),
        manualAdjustment: Value(manualAdjustment),
        baseCost: Value(baseCost),
        finalCost: Value(finalCost),
        paymentStatus: Value(paymentStatus),
        orderStatus: Value(orderStatus),
        createdAt: Value(createdAt),
        updatedAt: Value(updatedAt),
        createdBy: Value(createdBy),
        updatedBy: Value(updatedBy),
        syncStatus: const Value('synced'),
      ),
    );
  }
}
