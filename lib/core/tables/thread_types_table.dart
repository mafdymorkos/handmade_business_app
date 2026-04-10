import 'package:drift/drift.dart';

import 'table_mixins.dart';

class ThreadTypes extends Table with BaseTableMixin {
  TextColumn get name => text()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {name},
      ];
}