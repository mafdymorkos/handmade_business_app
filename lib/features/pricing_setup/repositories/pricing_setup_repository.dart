import 'package:drift/drift.dart';
import 'package:handmade_business_app/features/pricing_setup/models/base_price_view_model.dart';

import '../../../core/database/app_database.dart';
import '../models/priced_item_input.dart';

class PricingSetupRepository {
  PricingSetupRepository(this._database);

  final AppDatabase _database;

  Stream<List<ProductType>> watchProductTypes() {
    return _database.watchProductTypes();
  }

  Stream<List<Size>> watchSizes() {
    return _database.watchSizes();
  }

  Stream<List<ThreadType>> watchThreadTypes() {
    return _database.watchThreadTypes();
  }

  Stream<List<Accessory>> watchAccessories() {
    return _database.watchAccessories();
  }

  Stream<List<Addition>> watchAdditions() {
    return _database.watchAdditions();
  }

  Stream<List<BasePriceView>> watchBasePrices() {
    final query = _database.select(_database.basePrices).join([
      innerJoin(
        _database.productTypes,
        _database.productTypes.id.equalsExp(_database.basePrices.productTypeId),
      ),
      innerJoin(
        _database.sizes,
        _database.sizes.id.equalsExp(_database.basePrices.sizeId),
      ),
      innerJoin(
        _database.threadTypes,
        _database.threadTypes.id.equalsExp(_database.basePrices.threadTypeId),
      ),
    ])
      ..orderBy([
        OrderingTerm(
          expression: _database.basePrices.updatedAt,
          mode: OrderingMode.desc,
        ),
      ]);

    return query.watch().map(
          (rows) => rows.map((row) {
            final basePrice = row.readTable(_database.basePrices);
            final productType = row.readTable(_database.productTypes);
            final size = row.readTable(_database.sizes);
            final threadType = row.readTable(_database.threadTypes);

            return BasePriceView(
              id: basePrice.id,
              productTypeId: productType.id,
              productTypeName: productType.name,
              sizeId: size.id,
              sizeName: size.name,
              threadTypeId: threadType.id,
              threadTypeName: threadType.name,
              baseCost: basePrice.baseCost,
              updatedAt: basePrice.updatedAt,
            );
          }).toList(),
        );
  }

  Future<void> addProductType(String name) {
    return _database.addProductType(name);
  }

  Future<void> updateProductType({
    required String id,
    required String name,
  }) {
    return _database.updateProductType(id: id, name: name);
  }

  Future<void> deleteProductType(String id) {
    return _database.deleteProductType(id);
  }

  Future<void> addSize(String name) {
    return _database.addSize(name);
  }

  Future<void> updateSize({
    required String id,
    required String name,
  }) {
    return _database.updateSize(id: id, name: name);
  }

  Future<void> deleteSize(String id) {
    return _database.deleteSize(id);
  }

  Future<void> addThreadType(String name) {
    return _database.addThreadType(name);
  }

  Future<void> updateThreadType({
    required String id,
    required String name,
  }) {
    return _database.updateThreadType(id: id, name: name);
  }

  Future<void> deleteThreadType(String id) {
    return _database.deleteThreadType(id);
  }

  Future<void> addAccessory({
    required String name,
    required double price,
    String? productTypeId,
  }) {
    return _database.addAccessory(
      name: name,
      price: price,
      productTypeId: productTypeId,
    );
  }

  Future<void> updateAccessory({
    required String id,
    required PricedItemInput input,
  }) {
    return _database.updateAccessory(
      id: id,
      name: input.name,
      price: input.price,
      productTypeId: input.productTypeId,
    );
  }

  Future<void> deleteAccessory(String id) {
    return _database.deleteAccessory(id);
  }

  Future<void> addAddition({
    required String name,
    required double price,
    String? productTypeId,
  }) {
    return _database.addAddition(
      name: name,
      price: price,
      productTypeId: productTypeId,
    );
  }

  Future<void> updateAddition({
    required String id,
    required PricedItemInput input,
  }) {
    return _database.updateAddition(
      id: id,
      name: input.name,
      price: input.price,
      productTypeId: input.productTypeId,
    );
  }

  Future<void> deleteAddition(String id) {
    return _database.deleteAddition(id);
  }

  Future<void> saveBasePrice({
    String? id,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required double baseCost,
  }) {
    return _database.saveBasePrice(
      id: id,
      productTypeId: productTypeId,
      sizeId: sizeId,
      threadTypeId: threadTypeId,
      baseCost: baseCost,
    );
  }

  Future<void> deleteBasePrice(String id) {
    return _database.deleteBasePrice(id);
  }
}