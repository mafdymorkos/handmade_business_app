import 'package:drift/drift.dart';

import 'product_types_table.dart';
import 'sizes_table.dart';
import 'table_mixins.dart';
import 'thread_types_table.dart';

class BasePrices extends Table with BaseTableMixin {
  TextColumn get productTypeId => text().references(ProductTypes, #id)();

  TextColumn get sizeId => text().references(Sizes, #id)();

  TextColumn get threadTypeId => text().references(ThreadTypes, #id)();

  RealColumn get baseCost => real()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {productTypeId, sizeId, threadTypeId},
      ];
}