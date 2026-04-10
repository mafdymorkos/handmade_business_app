import 'package:drift/drift.dart';

import 'table_mixins.dart';

class Materials extends Table with BaseTableMixin {
  TextColumn get name => text()();

  TextColumn get type => text()();

  TextColumn get color => text().nullable()();

  TextColumn get unit => text()();

  RealColumn get stock => real().withDefault(const Constant(0))();

  RealColumn get minStock => real().withDefault(const Constant(0))();
}