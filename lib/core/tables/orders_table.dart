import 'package:drift/drift.dart';

import 'product_types_table.dart';
import 'sizes_table.dart';
import 'table_mixins.dart';
import 'thread_types_table.dart';

class Orders extends Table with BaseTableMixin {
  TextColumn get sourceType => text()();

  TextColumn get description => text()();

  TextColumn get notes => text().withDefault(const Constant(''))();

  TextColumn get productTypeId =>
      text().nullable().references(ProductTypes, #id)();

  TextColumn get sizeId => text().nullable().references(Sizes, #id)();

  TextColumn get threadTypeId =>
      text().nullable().references(ThreadTypes, #id)();

  IntColumn get threadCount => integer().nullable()();

  TextColumn get selectedAccessoryIdsJson => text().nullable()();

  TextColumn get selectedAdditionIdsJson => text().nullable()();

  RealColumn get manualAdjustment => real().nullable()();

  RealColumn get baseCost => real().nullable()();

  RealColumn get finalCost => real().nullable()();

  TextColumn get paymentStatus =>
      text().withDefault(const Constant('not_paid'))();

  TextColumn get orderStatus => text().withDefault(const Constant('new'))();
}