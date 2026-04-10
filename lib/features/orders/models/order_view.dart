class OrderView {
  const OrderView({
    required this.id,
    required this.sourceType,
    required this.description,
    required this.notes,
    required this.productTypeId,
    required this.productTypeName,
    required this.sizeId,
    required this.sizeName,
    required this.threadTypeId,
    required this.threadTypeName,
    required this.threadCount,
    required this.selectedAccessoryIdsJson,
    required this.selectedAdditionIdsJson,
    required this.manualAdjustment,
    required this.baseCost,
    required this.finalCost,
    required this.paymentStatus,
    required this.orderStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
  });

  final String id;
  final String sourceType;
  final String description;
  final String notes;

  final String? productTypeId;
  final String? productTypeName;

  final String? sizeId;
  final String? sizeName;

  final String? threadTypeId;
  final String? threadTypeName;

  final int? threadCount;
  final String? selectedAccessoryIdsJson;
  final String? selectedAdditionIdsJson;
  final double? manualAdjustment;
  final double? baseCost;
  final double? finalCost;

  final String paymentStatus;
  final String orderStatus;

  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
}