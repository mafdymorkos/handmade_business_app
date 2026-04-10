class MaterialView {
  const MaterialView({
    required this.id,
    required this.name,
    required this.type,
    required this.color,
    required this.unit,
    required this.stock,
    required this.minStock,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
  });

  final String id;
  final String name;
  final String type;
  final String? color;
  final String unit;
  final double stock;
  final double minStock;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;

  bool get isOutOfStock => stock <= 0;
  bool get isLowStock => stock <= minStock;
  double get shortageAmount => stock >= minStock ? 0 : (minStock - stock);
}