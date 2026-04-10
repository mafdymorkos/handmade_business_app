import 'package:drift/drift.dart';

import 'product_types_table.dart';
import 'table_mixins.dart';

class Accessories extends Table with BaseTableMixin {
  TextColumn get name => text()();

  RealColumn get price => real()();

  TextColumn get productTypeId =>
      text().nullable().references(ProductTypes, #id)();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {name, productTypeId},
      ];
}