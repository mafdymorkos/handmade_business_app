import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../models/order_view.dart';

class OrdersRepository {
  OrdersRepository(this._database);

  final AppDatabase _database;

  Stream<List<OrderView>> watchOrderViews() {
    final query = _database.select(_database.orders).join([
      leftOuterJoin(
        _database.productTypes,
        _database.productTypes.id.equalsExp(_database.orders.productTypeId),
      ),
      leftOuterJoin(
        _database.sizes,
        _database.sizes.id.equalsExp(_database.orders.sizeId),
      ),
      leftOuterJoin(
        _database.threadTypes,
        _database.threadTypes.id.equalsExp(_database.orders.threadTypeId),
      ),
    ])
      ..orderBy([
        OrderingTerm(
          expression: _database.orders.updatedAt,
          mode: OrderingMode.desc,
        ),
      ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        final order = row.readTable(_database.orders);
        final productType = row.readTableOrNull(_database.productTypes);
        final size = row.readTableOrNull(_database.sizes);
        final threadType = row.readTableOrNull(_database.threadTypes);

        return OrderView(
          id: order.id,
          sourceType: order.sourceType,
          description: order.description,
          notes: order.notes,
          productTypeId: order.productTypeId,
          productTypeName: productType?.name,
          sizeId: order.sizeId,
          sizeName: size?.name,
          threadTypeId: order.threadTypeId,
          threadTypeName: threadType?.name,
          threadCount: order.threadCount,
          selectedAccessoryIdsJson: order.selectedAccessoryIdsJson,
          selectedAdditionIdsJson: order.selectedAdditionIdsJson,
          manualAdjustment: order.manualAdjustment,
          baseCost: order.baseCost,
          finalCost: order.finalCost,
          paymentStatus: order.paymentStatus,
          orderStatus: order.orderStatus,
          createdAt: order.createdAt,
          updatedAt: order.updatedAt,
          createdBy: order.createdBy,
          updatedBy: order.updatedBy,
        );
      }).toList();
    });
  }

  Future<void> createManualOrder({
    required String description,
    required String notes,
    required double? finalCost,
    required String paymentStatus,
    required String orderStatus,
  }) {
    return _database.insertManualOrder(
      description: description,
      notes: notes,
      finalCost: finalCost,
      paymentStatus: paymentStatus,
      orderStatus: orderStatus,
    );
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String orderStatus,
  }) {
    return _database.updateOrderStatus(
      orderId: orderId,
      orderStatus: orderStatus,
    );
  }

  Future<void> updatePaymentStatus({
    required String orderId,
    required String paymentStatus,
  }) {
    return _database.updatePaymentStatus(
      orderId: orderId,
      paymentStatus: paymentStatus,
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
  }) {
    return _database.updateOrder(
      orderId: orderId,
      description: description,
      notes: notes,
      productTypeId: productTypeId,
      sizeId: sizeId,
      threadTypeId: threadTypeId,
      threadCount: threadCount,
      selectedAccessoryIds: selectedAccessoryIds,
      selectedAdditionIds: selectedAdditionIds,
      manualAdjustment: manualAdjustment,
      baseCost: baseCost,
      finalCost: finalCost,
      paymentStatus: paymentStatus,
      orderStatus: orderStatus,
    );
  }

  Future<void> deleteOrder(String orderId) {
    return _database.deleteOrder(orderId);
  }

  Future<double?> getBaseCost({
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
  }) {
    return _database.getBaseCostForCombination(
      productTypeId: productTypeId,
      sizeId: sizeId,
      threadTypeId: threadTypeId,
    );
  }
}