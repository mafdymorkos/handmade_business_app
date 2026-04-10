import 'package:drift/drift.dart';

import 'product_types_table.dart';
import 'sizes_table.dart';
import 'table_mixins.dart';
import 'thread_types_table.dart';

class Templates extends Table with BaseTableMixin {
  TextColumn get name => text()();

  TextColumn get productTypeId => text().references(ProductTypes, #id)();

  TextColumn get sizeId => text().references(Sizes, #id)();

  TextColumn get threadTypeId => text().references(ThreadTypes, #id)();

  IntColumn get threadCount => integer().withDefault(const Constant(1))();

  TextColumn get selectedAccessoryIdsJson =>
      text().withDefault(const Constant('[]'))();

  TextColumn get selectedAdditionIdsJson =>
      text().withDefault(const Constant('[]'))();

  RealColumn get manualAdjustment =>
      real().withDefault(const Constant(0))();

  TextColumn get notes => text().withDefault(const Constant(''))();

  RealColumn get finalCost => real()();
}