import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final databaseBootstrapProvider = FutureProvider<void>((ref) async {
  final database = ref.read(appDatabaseProvider);
  await database.seedStarterData();
});

final productTypesProvider = FutureProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.getAllProductTypes();
});

final sizesProvider = FutureProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.getAllSizes();
});

final threadTypesProvider = FutureProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.getAllThreadTypes();
});

final accessoriesProvider = FutureProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.getAllAccessories();
});

final additionsProvider = FutureProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.getAllAdditions();
});

final materialsProvider = StreamProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.watchAllMaterials();
});

final ordersProvider = StreamProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.watchAllOrders();
});

final templatesProvider = StreamProvider((ref) {
  final database = ref.read(appDatabaseProvider);
  return database.watchAllTemplates();
});