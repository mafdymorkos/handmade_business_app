import 'dart:math';

import 'package:drift/drift.dart';

final Random _random = Random();

String generateAppId() {
  final time = DateTime.now().microsecondsSinceEpoch;
  final randomPart = _random.nextInt(1 << 32).toRadixString(16);
  return '${time}_$randomPart';
}

mixin BaseTableMixin on Table {
  TextColumn get id => text().clientDefault(generateAppId)();

  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  TextColumn get createdBy => text().nullable()();

  TextColumn get updatedBy => text().nullable()();

  TextColumn get syncStatus =>
      text().withDefault(const Constant('local_only'))();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}