class OrdersFiltersState {
  const OrdersFiltersState({
    this.query = '',
    this.paymentStatus,
    this.orderStatus,
    this.sourceType,
    this.fromDate,
    this.toDate,
    this.minPrice,
    this.maxPrice,
  });

  final String query;
  final String? paymentStatus;
  final String? orderStatus;
  final String? sourceType;
  final DateTime? fromDate;
  final DateTime? toDate;
  final double? minPrice;
  final double? maxPrice;

  static const Object _unset = Object();

  OrdersFiltersState copyWith({
    String? query,
    Object? paymentStatus = _unset,
    Object? orderStatus = _unset,
    Object? sourceType = _unset,
    Object? fromDate = _unset,
    Object? toDate = _unset,
    Object? minPrice = _unset,
    Object? maxPrice = _unset,
  }) {
    return OrdersFiltersState(
      query: query ?? this.query,
      paymentStatus: identical(paymentStatus, _unset)
          ? this.paymentStatus
          : paymentStatus as String?,
      orderStatus: identical(orderStatus, _unset)
          ? this.orderStatus
          : orderStatus as String?,
      sourceType: identical(sourceType, _unset)
          ? this.sourceType
          : sourceType as String?,
      fromDate: identical(fromDate, _unset)
          ? this.fromDate
          : fromDate as DateTime?,
      toDate:
          identical(toDate, _unset) ? this.toDate : toDate as DateTime?,
      minPrice:
          identical(minPrice, _unset) ? this.minPrice : minPrice as double?,
      maxPrice:
          identical(maxPrice, _unset) ? this.maxPrice : maxPrice as double?,
    );
  }

  OrdersFiltersState clearAll() {
    return const OrdersFiltersState();
  }
}