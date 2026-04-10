import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/order_view.dart';
import '../models/orders_filters_state.dart';
import 'orders_repository_provider.dart';

class OrdersFiltersNotifier extends StateNotifier<OrdersFiltersState> {
  OrdersFiltersNotifier() : super(const OrdersFiltersState());

  void setQuery(String value) {
    state = state.copyWith(query: value);
  }

  void setPaymentStatus(String? value) {
    state = state.copyWith(paymentStatus: value);
  }

  void setOrderStatus(String? value) {
    state = state.copyWith(orderStatus: value);
  }

  void setSourceType(String? value) {
    state = state.copyWith(sourceType: value);
  }

  void setFromDate(DateTime? value) {
    state = state.copyWith(fromDate: value);
  }

  void setToDate(DateTime? value) {
    state = state.copyWith(toDate: value);
  }

  void setMinPrice(double? value) {
    state = state.copyWith(minPrice: value);
  }

  void setMaxPrice(double? value) {
    state = state.copyWith(maxPrice: value);
  }

  void clearAll() {
    state = state.clearAll();
  }
}

final ordersFiltersProvider =
    StateNotifierProvider<OrdersFiltersNotifier, OrdersFiltersState>((ref) {
  return OrdersFiltersNotifier();
});

final orderViewsProvider = StreamProvider<List<OrderView>>((ref) {
  final repository = ref.read(ordersRepositoryProvider);
  return repository.watchOrderViews();
});

final filteredOrderViewsProvider = Provider<AsyncValue<List<OrderView>>>((ref) {
  final ordersAsync = ref.watch(orderViewsProvider);
  final filters = ref.watch(ordersFiltersProvider);

  return ordersAsync.whenData((items) {
    return items.where((item) {
      final query = filters.query.trim().toLowerCase();

      final matchesQuery = query.isEmpty ||
          item.description.toLowerCase().contains(query) ||
          item.notes.toLowerCase().contains(query) ||
          (item.productTypeName?.toLowerCase().contains(query) ?? false) ||
          (item.sizeName?.toLowerCase().contains(query) ?? false) ||
          (item.threadTypeName?.toLowerCase().contains(query) ?? false) ||
          (item.createdBy?.toLowerCase().contains(query) ?? false) ||
          (item.updatedBy?.toLowerCase().contains(query) ?? false);

      final matchesPayment =
          filters.paymentStatus == null ||
          item.paymentStatus == filters.paymentStatus;

      final matchesOrderStatus =
          filters.orderStatus == null || item.orderStatus == filters.orderStatus;

      final matchesSource =
          filters.sourceType == null || item.sourceType == filters.sourceType;

      final orderDate = DateTime(
        item.createdAt.year,
        item.createdAt.month,
        item.createdAt.day,
      );

      final matchesFromDate =
          filters.fromDate == null || !orderDate.isBefore(filters.fromDate!);

      final matchesToDate =
          filters.toDate == null || !orderDate.isAfter(filters.toDate!);

      final price = item.finalCost;
      final matchesMinPrice =
          filters.minPrice == null ||
          (price != null && price >= filters.minPrice!);

      final matchesMaxPrice =
          filters.maxPrice == null ||
          (price != null && price <= filters.maxPrice!);

      return matchesQuery &&
          matchesPayment &&
          matchesOrderStatus &&
          matchesSource &&
          matchesFromDate &&
          matchesToDate &&
          matchesMinPrice &&
          matchesMaxPrice;
    }).toList();
  });
});