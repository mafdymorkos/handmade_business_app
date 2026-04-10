import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handmade_business_app/features/orders/repositories/order_repositories.dart';

import '../../../core/database/database_providers.dart';

final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  final database = ref.read(appDatabaseProvider);
  return OrdersRepository(database);
});