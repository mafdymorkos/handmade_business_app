class TemplateView {
  const TemplateView({
    required this.id,
    required this.name,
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
    required this.notes,
    required this.finalCost,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String productTypeId;
  final String productTypeName;
  final String sizeId;
  final String sizeName;
  final String threadTypeId;
  final String threadTypeName;
  final int threadCount;
  final String selectedAccessoryIdsJson;
  final String selectedAdditionIdsJson;
  final double manualAdjustment;
  final String notes;
  final double finalCost;
  final DateTime updatedAt;
}