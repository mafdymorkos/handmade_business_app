class BasePriceView {
  const BasePriceView({
    required this.id,
    required this.productTypeId,
    required this.productTypeName,
    required this.sizeId,
    required this.sizeName,
    required this.threadTypeId,
    required this.threadTypeName,
    required this.baseCost,
    required this.updatedAt,
  });

  final String id;
  final String productTypeId;
  final String productTypeName;
  final String sizeId;
  final String sizeName;
  final String threadTypeId;
  final String threadTypeName;
  final double baseCost;
  final DateTime updatedAt;
}