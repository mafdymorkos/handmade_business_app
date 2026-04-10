class PricedItemInput {
  const PricedItemInput({
    required this.name,
    required this.price,
    required this.productTypeId,
  });

  final String name;
  final double price;
  final String? productTypeId;
}