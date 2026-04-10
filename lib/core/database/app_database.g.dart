// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductTypesTable extends ProductTypes
    with TableInfo<$ProductTypesTable, ProductType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, updatedAt, createdBy, updatedBy, syncStatus, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_types';
  @override
  VerificationContext validateIntegrity(Insertable<ProductType> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {name},
      ];
  @override
  ProductType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductType(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $ProductTypesTable createAlias(String alias) {
    return $ProductTypesTable(attachedDatabase, alias);
  }
}

class ProductType extends DataClass implements Insertable<ProductType> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  const ProductType(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    return map;
  }

  ProductTypesCompanion toCompanion(bool nullToAbsent) {
    return ProductTypesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
    );
  }

  factory ProductType.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductType(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
    };
  }

  ProductType copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name}) =>
      ProductType(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
      );
  ProductType copyWithCompanion(ProductTypesCompanion data) {
    return ProductType(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductType(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, createdAt, updatedAt, createdBy, updatedBy, syncStatus, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductType &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name);
}

class ProductTypesCompanion extends UpdateCompanion<ProductType> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<int> rowid;
  const ProductTypesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductTypesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ProductType> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductTypesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<int>? rowid}) {
    return ProductTypesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductTypesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SizesTable extends Sizes with TableInfo<$SizesTable, Size> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SizesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, updatedAt, createdBy, updatedBy, syncStatus, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sizes';
  @override
  VerificationContext validateIntegrity(Insertable<Size> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {name},
      ];
  @override
  Size map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Size(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $SizesTable createAlias(String alias) {
    return $SizesTable(attachedDatabase, alias);
  }
}

class Size extends DataClass implements Insertable<Size> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  const Size(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    return map;
  }

  SizesCompanion toCompanion(bool nullToAbsent) {
    return SizesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
    );
  }

  factory Size.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Size(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
    };
  }

  Size copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name}) =>
      Size(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
      );
  Size copyWithCompanion(SizesCompanion data) {
    return Size(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Size(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, createdAt, updatedAt, createdBy, updatedBy, syncStatus, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Size &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name);
}

class SizesCompanion extends UpdateCompanion<Size> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<int> rowid;
  const SizesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SizesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Size> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SizesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<int>? rowid}) {
    return SizesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SizesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ThreadTypesTable extends ThreadTypes
    with TableInfo<$ThreadTypesTable, ThreadType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThreadTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, createdAt, updatedAt, createdBy, updatedBy, syncStatus, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'thread_types';
  @override
  VerificationContext validateIntegrity(Insertable<ThreadType> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {name},
      ];
  @override
  ThreadType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThreadType(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $ThreadTypesTable createAlias(String alias) {
    return $ThreadTypesTable(attachedDatabase, alias);
  }
}

class ThreadType extends DataClass implements Insertable<ThreadType> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  const ThreadType(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    return map;
  }

  ThreadTypesCompanion toCompanion(bool nullToAbsent) {
    return ThreadTypesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
    );
  }

  factory ThreadType.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThreadType(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
    };
  }

  ThreadType copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name}) =>
      ThreadType(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
      );
  ThreadType copyWithCompanion(ThreadTypesCompanion data) {
    return ThreadType(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThreadType(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, createdAt, updatedAt, createdBy, updatedBy, syncStatus, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThreadType &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name);
}

class ThreadTypesCompanion extends UpdateCompanion<ThreadType> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<int> rowid;
  const ThreadTypesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ThreadTypesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ThreadType> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ThreadTypesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<int>? rowid}) {
    return ThreadTypesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThreadTypesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BasePricesTable extends BasePrices
    with TableInfo<$BasePricesTable, BasePrice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BasePricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _productTypeIdMeta =
      const VerificationMeta('productTypeId');
  @override
  late final GeneratedColumn<String> productTypeId = GeneratedColumn<String>(
      'product_type_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES product_types (id)'));
  static const VerificationMeta _sizeIdMeta = const VerificationMeta('sizeId');
  @override
  late final GeneratedColumn<String> sizeId = GeneratedColumn<String>(
      'size_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES sizes (id)'));
  static const VerificationMeta _threadTypeIdMeta =
      const VerificationMeta('threadTypeId');
  @override
  late final GeneratedColumn<String> threadTypeId = GeneratedColumn<String>(
      'thread_type_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES thread_types (id)'));
  static const VerificationMeta _baseCostMeta =
      const VerificationMeta('baseCost');
  @override
  late final GeneratedColumn<double> baseCost = GeneratedColumn<double>(
      'base_cost', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        createdBy,
        updatedBy,
        syncStatus,
        productTypeId,
        sizeId,
        threadTypeId,
        baseCost
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'base_prices';
  @override
  VerificationContext validateIntegrity(Insertable<BasePrice> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('product_type_id')) {
      context.handle(
          _productTypeIdMeta,
          productTypeId.isAcceptableOrUnknown(
              data['product_type_id']!, _productTypeIdMeta));
    } else if (isInserting) {
      context.missing(_productTypeIdMeta);
    }
    if (data.containsKey('size_id')) {
      context.handle(_sizeIdMeta,
          sizeId.isAcceptableOrUnknown(data['size_id']!, _sizeIdMeta));
    } else if (isInserting) {
      context.missing(_sizeIdMeta);
    }
    if (data.containsKey('thread_type_id')) {
      context.handle(
          _threadTypeIdMeta,
          threadTypeId.isAcceptableOrUnknown(
              data['thread_type_id']!, _threadTypeIdMeta));
    } else if (isInserting) {
      context.missing(_threadTypeIdMeta);
    }
    if (data.containsKey('base_cost')) {
      context.handle(_baseCostMeta,
          baseCost.isAcceptableOrUnknown(data['base_cost']!, _baseCostMeta));
    } else if (isInserting) {
      context.missing(_baseCostMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {productTypeId, sizeId, threadTypeId},
      ];
  @override
  BasePrice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BasePrice(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      productTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}product_type_id'])!,
      sizeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}size_id'])!,
      threadTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thread_type_id'])!,
      baseCost: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}base_cost'])!,
    );
  }

  @override
  $BasePricesTable createAlias(String alias) {
    return $BasePricesTable(attachedDatabase, alias);
  }
}

class BasePrice extends DataClass implements Insertable<BasePrice> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String productTypeId;
  final String sizeId;
  final String threadTypeId;
  final double baseCost;
  const BasePrice(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.productTypeId,
      required this.sizeId,
      required this.threadTypeId,
      required this.baseCost});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['product_type_id'] = Variable<String>(productTypeId);
    map['size_id'] = Variable<String>(sizeId);
    map['thread_type_id'] = Variable<String>(threadTypeId);
    map['base_cost'] = Variable<double>(baseCost);
    return map;
  }

  BasePricesCompanion toCompanion(bool nullToAbsent) {
    return BasePricesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      productTypeId: Value(productTypeId),
      sizeId: Value(sizeId),
      threadTypeId: Value(threadTypeId),
      baseCost: Value(baseCost),
    );
  }

  factory BasePrice.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BasePrice(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      productTypeId: serializer.fromJson<String>(json['productTypeId']),
      sizeId: serializer.fromJson<String>(json['sizeId']),
      threadTypeId: serializer.fromJson<String>(json['threadTypeId']),
      baseCost: serializer.fromJson<double>(json['baseCost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'productTypeId': serializer.toJson<String>(productTypeId),
      'sizeId': serializer.toJson<String>(sizeId),
      'threadTypeId': serializer.toJson<String>(threadTypeId),
      'baseCost': serializer.toJson<double>(baseCost),
    };
  }

  BasePrice copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? productTypeId,
          String? sizeId,
          String? threadTypeId,
          double? baseCost}) =>
      BasePrice(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        productTypeId: productTypeId ?? this.productTypeId,
        sizeId: sizeId ?? this.sizeId,
        threadTypeId: threadTypeId ?? this.threadTypeId,
        baseCost: baseCost ?? this.baseCost,
      );
  BasePrice copyWithCompanion(BasePricesCompanion data) {
    return BasePrice(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      productTypeId: data.productTypeId.present
          ? data.productTypeId.value
          : this.productTypeId,
      sizeId: data.sizeId.present ? data.sizeId.value : this.sizeId,
      threadTypeId: data.threadTypeId.present
          ? data.threadTypeId.value
          : this.threadTypeId,
      baseCost: data.baseCost.present ? data.baseCost.value : this.baseCost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BasePrice(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('sizeId: $sizeId, ')
          ..write('threadTypeId: $threadTypeId, ')
          ..write('baseCost: $baseCost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, createdBy,
      updatedBy, syncStatus, productTypeId, sizeId, threadTypeId, baseCost);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BasePrice &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.productTypeId == this.productTypeId &&
          other.sizeId == this.sizeId &&
          other.threadTypeId == this.threadTypeId &&
          other.baseCost == this.baseCost);
}

class BasePricesCompanion extends UpdateCompanion<BasePrice> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> productTypeId;
  final Value<String> sizeId;
  final Value<String> threadTypeId;
  final Value<double> baseCost;
  final Value<int> rowid;
  const BasePricesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.productTypeId = const Value.absent(),
    this.sizeId = const Value.absent(),
    this.threadTypeId = const Value.absent(),
    this.baseCost = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BasePricesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    required double baseCost,
    this.rowid = const Value.absent(),
  })  : productTypeId = Value(productTypeId),
        sizeId = Value(sizeId),
        threadTypeId = Value(threadTypeId),
        baseCost = Value(baseCost);
  static Insertable<BasePrice> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? productTypeId,
    Expression<String>? sizeId,
    Expression<String>? threadTypeId,
    Expression<double>? baseCost,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (productTypeId != null) 'product_type_id': productTypeId,
      if (sizeId != null) 'size_id': sizeId,
      if (threadTypeId != null) 'thread_type_id': threadTypeId,
      if (baseCost != null) 'base_cost': baseCost,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BasePricesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? productTypeId,
      Value<String>? sizeId,
      Value<String>? threadTypeId,
      Value<double>? baseCost,
      Value<int>? rowid}) {
    return BasePricesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      productTypeId: productTypeId ?? this.productTypeId,
      sizeId: sizeId ?? this.sizeId,
      threadTypeId: threadTypeId ?? this.threadTypeId,
      baseCost: baseCost ?? this.baseCost,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (productTypeId.present) {
      map['product_type_id'] = Variable<String>(productTypeId.value);
    }
    if (sizeId.present) {
      map['size_id'] = Variable<String>(sizeId.value);
    }
    if (threadTypeId.present) {
      map['thread_type_id'] = Variable<String>(threadTypeId.value);
    }
    if (baseCost.present) {
      map['base_cost'] = Variable<double>(baseCost.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BasePricesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('sizeId: $sizeId, ')
          ..write('threadTypeId: $threadTypeId, ')
          ..write('baseCost: $baseCost, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccessoriesTable extends Accessories
    with TableInfo<$AccessoriesTable, Accessory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccessoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _productTypeIdMeta =
      const VerificationMeta('productTypeId');
  @override
  late final GeneratedColumn<String> productTypeId = GeneratedColumn<String>(
      'product_type_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES product_types (id)'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        createdBy,
        updatedBy,
        syncStatus,
        name,
        price,
        productTypeId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accessories';
  @override
  VerificationContext validateIntegrity(Insertable<Accessory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('product_type_id')) {
      context.handle(
          _productTypeIdMeta,
          productTypeId.isAcceptableOrUnknown(
              data['product_type_id']!, _productTypeIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {name, productTypeId},
      ];
  @override
  Accessory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Accessory(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      productTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_type_id']),
    );
  }

  @override
  $AccessoriesTable createAlias(String alias) {
    return $AccessoriesTable(attachedDatabase, alias);
  }
}

class Accessory extends DataClass implements Insertable<Accessory> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  final double price;
  final String? productTypeId;
  const Accessory(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name,
      required this.price,
      this.productTypeId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<double>(price);
    if (!nullToAbsent || productTypeId != null) {
      map['product_type_id'] = Variable<String>(productTypeId);
    }
    return map;
  }

  AccessoriesCompanion toCompanion(bool nullToAbsent) {
    return AccessoriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
      price: Value(price),
      productTypeId: productTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(productTypeId),
    );
  }

  factory Accessory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Accessory(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<double>(json['price']),
      productTypeId: serializer.fromJson<String?>(json['productTypeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<double>(price),
      'productTypeId': serializer.toJson<String?>(productTypeId),
    };
  }

  Accessory copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name,
          double? price,
          Value<String?> productTypeId = const Value.absent()}) =>
      Accessory(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
        price: price ?? this.price,
        productTypeId:
            productTypeId.present ? productTypeId.value : this.productTypeId,
      );
  Accessory copyWithCompanion(AccessoriesCompanion data) {
    return Accessory(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      productTypeId: data.productTypeId.present
          ? data.productTypeId.value
          : this.productTypeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Accessory(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('productTypeId: $productTypeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, createdBy,
      updatedBy, syncStatus, name, price, productTypeId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Accessory &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.price == this.price &&
          other.productTypeId == this.productTypeId);
}

class AccessoriesCompanion extends UpdateCompanion<Accessory> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<double> price;
  final Value<String?> productTypeId;
  final Value<int> rowid;
  const AccessoriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.productTypeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccessoriesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    required double price,
    this.productTypeId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : name = Value(name),
        price = Value(price);
  static Insertable<Accessory> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<double>? price,
    Expression<String>? productTypeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (productTypeId != null) 'product_type_id': productTypeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccessoriesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<double>? price,
      Value<String?>? productTypeId,
      Value<int>? rowid}) {
    return AccessoriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      price: price ?? this.price,
      productTypeId: productTypeId ?? this.productTypeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (productTypeId.present) {
      map['product_type_id'] = Variable<String>(productTypeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccessoriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdditionsTable extends Additions
    with TableInfo<$AdditionsTable, Addition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _productTypeIdMeta =
      const VerificationMeta('productTypeId');
  @override
  late final GeneratedColumn<String> productTypeId = GeneratedColumn<String>(
      'product_type_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES product_types (id)'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        createdBy,
        updatedBy,
        syncStatus,
        name,
        price,
        productTypeId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'additions';
  @override
  VerificationContext validateIntegrity(Insertable<Addition> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('product_type_id')) {
      context.handle(
          _productTypeIdMeta,
          productTypeId.isAcceptableOrUnknown(
              data['product_type_id']!, _productTypeIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {name, productTypeId},
      ];
  @override
  Addition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Addition(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      productTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_type_id']),
    );
  }

  @override
  $AdditionsTable createAlias(String alias) {
    return $AdditionsTable(attachedDatabase, alias);
  }
}

class Addition extends DataClass implements Insertable<Addition> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  final double price;
  final String? productTypeId;
  const Addition(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name,
      required this.price,
      this.productTypeId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<double>(price);
    if (!nullToAbsent || productTypeId != null) {
      map['product_type_id'] = Variable<String>(productTypeId);
    }
    return map;
  }

  AdditionsCompanion toCompanion(bool nullToAbsent) {
    return AdditionsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
      price: Value(price),
      productTypeId: productTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(productTypeId),
    );
  }

  factory Addition.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Addition(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<double>(json['price']),
      productTypeId: serializer.fromJson<String?>(json['productTypeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<double>(price),
      'productTypeId': serializer.toJson<String?>(productTypeId),
    };
  }

  Addition copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name,
          double? price,
          Value<String?> productTypeId = const Value.absent()}) =>
      Addition(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
        price: price ?? this.price,
        productTypeId:
            productTypeId.present ? productTypeId.value : this.productTypeId,
      );
  Addition copyWithCompanion(AdditionsCompanion data) {
    return Addition(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      productTypeId: data.productTypeId.present
          ? data.productTypeId.value
          : this.productTypeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Addition(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('productTypeId: $productTypeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, createdBy,
      updatedBy, syncStatus, name, price, productTypeId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Addition &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.price == this.price &&
          other.productTypeId == this.productTypeId);
}

class AdditionsCompanion extends UpdateCompanion<Addition> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<double> price;
  final Value<String?> productTypeId;
  final Value<int> rowid;
  const AdditionsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.productTypeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdditionsCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    required double price,
    this.productTypeId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : name = Value(name),
        price = Value(price);
  static Insertable<Addition> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<double>? price,
    Expression<String>? productTypeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (productTypeId != null) 'product_type_id': productTypeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdditionsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<double>? price,
      Value<String?>? productTypeId,
      Value<int>? rowid}) {
    return AdditionsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      price: price ?? this.price,
      productTypeId: productTypeId ?? this.productTypeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (productTypeId.present) {
      map['product_type_id'] = Variable<String>(productTypeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdditionsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplatesTable extends Templates
    with TableInfo<$TemplatesTable, Template> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productTypeIdMeta =
      const VerificationMeta('productTypeId');
  @override
  late final GeneratedColumn<String> productTypeId = GeneratedColumn<String>(
      'product_type_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES product_types (id)'));
  static const VerificationMeta _sizeIdMeta = const VerificationMeta('sizeId');
  @override
  late final GeneratedColumn<String> sizeId = GeneratedColumn<String>(
      'size_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES sizes (id)'));
  static const VerificationMeta _threadTypeIdMeta =
      const VerificationMeta('threadTypeId');
  @override
  late final GeneratedColumn<String> threadTypeId = GeneratedColumn<String>(
      'thread_type_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES thread_types (id)'));
  static const VerificationMeta _threadCountMeta =
      const VerificationMeta('threadCount');
  @override
  late final GeneratedColumn<int> threadCount = GeneratedColumn<int>(
      'thread_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _selectedAccessoryIdsJsonMeta =
      const VerificationMeta('selectedAccessoryIdsJson');
  @override
  late final GeneratedColumn<String> selectedAccessoryIdsJson =
      GeneratedColumn<String>('selected_accessory_ids_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _selectedAdditionIdsJsonMeta =
      const VerificationMeta('selectedAdditionIdsJson');
  @override
  late final GeneratedColumn<String> selectedAdditionIdsJson =
      GeneratedColumn<String>('selected_addition_ids_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _manualAdjustmentMeta =
      const VerificationMeta('manualAdjustment');
  @override
  late final GeneratedColumn<double> manualAdjustment = GeneratedColumn<double>(
      'manual_adjustment', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _finalCostMeta =
      const VerificationMeta('finalCost');
  @override
  late final GeneratedColumn<double> finalCost = GeneratedColumn<double>(
      'final_cost', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        createdBy,
        updatedBy,
        syncStatus,
        name,
        productTypeId,
        sizeId,
        threadTypeId,
        threadCount,
        selectedAccessoryIdsJson,
        selectedAdditionIdsJson,
        manualAdjustment,
        notes,
        finalCost
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates';
  @override
  VerificationContext validateIntegrity(Insertable<Template> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('product_type_id')) {
      context.handle(
          _productTypeIdMeta,
          productTypeId.isAcceptableOrUnknown(
              data['product_type_id']!, _productTypeIdMeta));
    } else if (isInserting) {
      context.missing(_productTypeIdMeta);
    }
    if (data.containsKey('size_id')) {
      context.handle(_sizeIdMeta,
          sizeId.isAcceptableOrUnknown(data['size_id']!, _sizeIdMeta));
    } else if (isInserting) {
      context.missing(_sizeIdMeta);
    }
    if (data.containsKey('thread_type_id')) {
      context.handle(
          _threadTypeIdMeta,
          threadTypeId.isAcceptableOrUnknown(
              data['thread_type_id']!, _threadTypeIdMeta));
    } else if (isInserting) {
      context.missing(_threadTypeIdMeta);
    }
    if (data.containsKey('thread_count')) {
      context.handle(
          _threadCountMeta,
          threadCount.isAcceptableOrUnknown(
              data['thread_count']!, _threadCountMeta));
    }
    if (data.containsKey('selected_accessory_ids_json')) {
      context.handle(
          _selectedAccessoryIdsJsonMeta,
          selectedAccessoryIdsJson.isAcceptableOrUnknown(
              data['selected_accessory_ids_json']!,
              _selectedAccessoryIdsJsonMeta));
    }
    if (data.containsKey('selected_addition_ids_json')) {
      context.handle(
          _selectedAdditionIdsJsonMeta,
          selectedAdditionIdsJson.isAcceptableOrUnknown(
              data['selected_addition_ids_json']!,
              _selectedAdditionIdsJsonMeta));
    }
    if (data.containsKey('manual_adjustment')) {
      context.handle(
          _manualAdjustmentMeta,
          manualAdjustment.isAcceptableOrUnknown(
              data['manual_adjustment']!, _manualAdjustmentMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('final_cost')) {
      context.handle(_finalCostMeta,
          finalCost.isAcceptableOrUnknown(data['final_cost']!, _finalCostMeta));
    } else if (isInserting) {
      context.missing(_finalCostMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Template map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Template(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      productTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}product_type_id'])!,
      sizeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}size_id'])!,
      threadTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thread_type_id'])!,
      threadCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}thread_count'])!,
      selectedAccessoryIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}selected_accessory_ids_json'])!,
      selectedAdditionIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}selected_addition_ids_json'])!,
      manualAdjustment: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}manual_adjustment'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      finalCost: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}final_cost'])!,
    );
  }

  @override
  $TemplatesTable createAlias(String alias) {
    return $TemplatesTable(attachedDatabase, alias);
  }
}

class Template extends DataClass implements Insertable<Template> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  final String productTypeId;
  final String sizeId;
  final String threadTypeId;
  final int threadCount;
  final String selectedAccessoryIdsJson;
  final String selectedAdditionIdsJson;
  final double manualAdjustment;
  final String notes;
  final double finalCost;
  const Template(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name,
      required this.productTypeId,
      required this.sizeId,
      required this.threadTypeId,
      required this.threadCount,
      required this.selectedAccessoryIdsJson,
      required this.selectedAdditionIdsJson,
      required this.manualAdjustment,
      required this.notes,
      required this.finalCost});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    map['product_type_id'] = Variable<String>(productTypeId);
    map['size_id'] = Variable<String>(sizeId);
    map['thread_type_id'] = Variable<String>(threadTypeId);
    map['thread_count'] = Variable<int>(threadCount);
    map['selected_accessory_ids_json'] =
        Variable<String>(selectedAccessoryIdsJson);
    map['selected_addition_ids_json'] =
        Variable<String>(selectedAdditionIdsJson);
    map['manual_adjustment'] = Variable<double>(manualAdjustment);
    map['notes'] = Variable<String>(notes);
    map['final_cost'] = Variable<double>(finalCost);
    return map;
  }

  TemplatesCompanion toCompanion(bool nullToAbsent) {
    return TemplatesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
      productTypeId: Value(productTypeId),
      sizeId: Value(sizeId),
      threadTypeId: Value(threadTypeId),
      threadCount: Value(threadCount),
      selectedAccessoryIdsJson: Value(selectedAccessoryIdsJson),
      selectedAdditionIdsJson: Value(selectedAdditionIdsJson),
      manualAdjustment: Value(manualAdjustment),
      notes: Value(notes),
      finalCost: Value(finalCost),
    );
  }

  factory Template.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Template(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      productTypeId: serializer.fromJson<String>(json['productTypeId']),
      sizeId: serializer.fromJson<String>(json['sizeId']),
      threadTypeId: serializer.fromJson<String>(json['threadTypeId']),
      threadCount: serializer.fromJson<int>(json['threadCount']),
      selectedAccessoryIdsJson:
          serializer.fromJson<String>(json['selectedAccessoryIdsJson']),
      selectedAdditionIdsJson:
          serializer.fromJson<String>(json['selectedAdditionIdsJson']),
      manualAdjustment: serializer.fromJson<double>(json['manualAdjustment']),
      notes: serializer.fromJson<String>(json['notes']),
      finalCost: serializer.fromJson<double>(json['finalCost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
      'productTypeId': serializer.toJson<String>(productTypeId),
      'sizeId': serializer.toJson<String>(sizeId),
      'threadTypeId': serializer.toJson<String>(threadTypeId),
      'threadCount': serializer.toJson<int>(threadCount),
      'selectedAccessoryIdsJson':
          serializer.toJson<String>(selectedAccessoryIdsJson),
      'selectedAdditionIdsJson':
          serializer.toJson<String>(selectedAdditionIdsJson),
      'manualAdjustment': serializer.toJson<double>(manualAdjustment),
      'notes': serializer.toJson<String>(notes),
      'finalCost': serializer.toJson<double>(finalCost),
    };
  }

  Template copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name,
          String? productTypeId,
          String? sizeId,
          String? threadTypeId,
          int? threadCount,
          String? selectedAccessoryIdsJson,
          String? selectedAdditionIdsJson,
          double? manualAdjustment,
          String? notes,
          double? finalCost}) =>
      Template(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
        productTypeId: productTypeId ?? this.productTypeId,
        sizeId: sizeId ?? this.sizeId,
        threadTypeId: threadTypeId ?? this.threadTypeId,
        threadCount: threadCount ?? this.threadCount,
        selectedAccessoryIdsJson:
            selectedAccessoryIdsJson ?? this.selectedAccessoryIdsJson,
        selectedAdditionIdsJson:
            selectedAdditionIdsJson ?? this.selectedAdditionIdsJson,
        manualAdjustment: manualAdjustment ?? this.manualAdjustment,
        notes: notes ?? this.notes,
        finalCost: finalCost ?? this.finalCost,
      );
  Template copyWithCompanion(TemplatesCompanion data) {
    return Template(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      productTypeId: data.productTypeId.present
          ? data.productTypeId.value
          : this.productTypeId,
      sizeId: data.sizeId.present ? data.sizeId.value : this.sizeId,
      threadTypeId: data.threadTypeId.present
          ? data.threadTypeId.value
          : this.threadTypeId,
      threadCount:
          data.threadCount.present ? data.threadCount.value : this.threadCount,
      selectedAccessoryIdsJson: data.selectedAccessoryIdsJson.present
          ? data.selectedAccessoryIdsJson.value
          : this.selectedAccessoryIdsJson,
      selectedAdditionIdsJson: data.selectedAdditionIdsJson.present
          ? data.selectedAdditionIdsJson.value
          : this.selectedAdditionIdsJson,
      manualAdjustment: data.manualAdjustment.present
          ? data.manualAdjustment.value
          : this.manualAdjustment,
      notes: data.notes.present ? data.notes.value : this.notes,
      finalCost: data.finalCost.present ? data.finalCost.value : this.finalCost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Template(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('sizeId: $sizeId, ')
          ..write('threadTypeId: $threadTypeId, ')
          ..write('threadCount: $threadCount, ')
          ..write('selectedAccessoryIdsJson: $selectedAccessoryIdsJson, ')
          ..write('selectedAdditionIdsJson: $selectedAdditionIdsJson, ')
          ..write('manualAdjustment: $manualAdjustment, ')
          ..write('notes: $notes, ')
          ..write('finalCost: $finalCost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      createdBy,
      updatedBy,
      syncStatus,
      name,
      productTypeId,
      sizeId,
      threadTypeId,
      threadCount,
      selectedAccessoryIdsJson,
      selectedAdditionIdsJson,
      manualAdjustment,
      notes,
      finalCost);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Template &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.productTypeId == this.productTypeId &&
          other.sizeId == this.sizeId &&
          other.threadTypeId == this.threadTypeId &&
          other.threadCount == this.threadCount &&
          other.selectedAccessoryIdsJson == this.selectedAccessoryIdsJson &&
          other.selectedAdditionIdsJson == this.selectedAdditionIdsJson &&
          other.manualAdjustment == this.manualAdjustment &&
          other.notes == this.notes &&
          other.finalCost == this.finalCost);
}

class TemplatesCompanion extends UpdateCompanion<Template> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<String> productTypeId;
  final Value<String> sizeId;
  final Value<String> threadTypeId;
  final Value<int> threadCount;
  final Value<String> selectedAccessoryIdsJson;
  final Value<String> selectedAdditionIdsJson;
  final Value<double> manualAdjustment;
  final Value<String> notes;
  final Value<double> finalCost;
  final Value<int> rowid;
  const TemplatesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.productTypeId = const Value.absent(),
    this.sizeId = const Value.absent(),
    this.threadTypeId = const Value.absent(),
    this.threadCount = const Value.absent(),
    this.selectedAccessoryIdsJson = const Value.absent(),
    this.selectedAdditionIdsJson = const Value.absent(),
    this.manualAdjustment = const Value.absent(),
    this.notes = const Value.absent(),
    this.finalCost = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplatesCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    required String productTypeId,
    required String sizeId,
    required String threadTypeId,
    this.threadCount = const Value.absent(),
    this.selectedAccessoryIdsJson = const Value.absent(),
    this.selectedAdditionIdsJson = const Value.absent(),
    this.manualAdjustment = const Value.absent(),
    this.notes = const Value.absent(),
    required double finalCost,
    this.rowid = const Value.absent(),
  })  : name = Value(name),
        productTypeId = Value(productTypeId),
        sizeId = Value(sizeId),
        threadTypeId = Value(threadTypeId),
        finalCost = Value(finalCost);
  static Insertable<Template> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<String>? productTypeId,
    Expression<String>? sizeId,
    Expression<String>? threadTypeId,
    Expression<int>? threadCount,
    Expression<String>? selectedAccessoryIdsJson,
    Expression<String>? selectedAdditionIdsJson,
    Expression<double>? manualAdjustment,
    Expression<String>? notes,
    Expression<double>? finalCost,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (productTypeId != null) 'product_type_id': productTypeId,
      if (sizeId != null) 'size_id': sizeId,
      if (threadTypeId != null) 'thread_type_id': threadTypeId,
      if (threadCount != null) 'thread_count': threadCount,
      if (selectedAccessoryIdsJson != null)
        'selected_accessory_ids_json': selectedAccessoryIdsJson,
      if (selectedAdditionIdsJson != null)
        'selected_addition_ids_json': selectedAdditionIdsJson,
      if (manualAdjustment != null) 'manual_adjustment': manualAdjustment,
      if (notes != null) 'notes': notes,
      if (finalCost != null) 'final_cost': finalCost,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplatesCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<String>? productTypeId,
      Value<String>? sizeId,
      Value<String>? threadTypeId,
      Value<int>? threadCount,
      Value<String>? selectedAccessoryIdsJson,
      Value<String>? selectedAdditionIdsJson,
      Value<double>? manualAdjustment,
      Value<String>? notes,
      Value<double>? finalCost,
      Value<int>? rowid}) {
    return TemplatesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      productTypeId: productTypeId ?? this.productTypeId,
      sizeId: sizeId ?? this.sizeId,
      threadTypeId: threadTypeId ?? this.threadTypeId,
      threadCount: threadCount ?? this.threadCount,
      selectedAccessoryIdsJson:
          selectedAccessoryIdsJson ?? this.selectedAccessoryIdsJson,
      selectedAdditionIdsJson:
          selectedAdditionIdsJson ?? this.selectedAdditionIdsJson,
      manualAdjustment: manualAdjustment ?? this.manualAdjustment,
      notes: notes ?? this.notes,
      finalCost: finalCost ?? this.finalCost,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (productTypeId.present) {
      map['product_type_id'] = Variable<String>(productTypeId.value);
    }
    if (sizeId.present) {
      map['size_id'] = Variable<String>(sizeId.value);
    }
    if (threadTypeId.present) {
      map['thread_type_id'] = Variable<String>(threadTypeId.value);
    }
    if (threadCount.present) {
      map['thread_count'] = Variable<int>(threadCount.value);
    }
    if (selectedAccessoryIdsJson.present) {
      map['selected_accessory_ids_json'] =
          Variable<String>(selectedAccessoryIdsJson.value);
    }
    if (selectedAdditionIdsJson.present) {
      map['selected_addition_ids_json'] =
          Variable<String>(selectedAdditionIdsJson.value);
    }
    if (manualAdjustment.present) {
      map['manual_adjustment'] = Variable<double>(manualAdjustment.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (finalCost.present) {
      map['final_cost'] = Variable<double>(finalCost.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplatesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('sizeId: $sizeId, ')
          ..write('threadTypeId: $threadTypeId, ')
          ..write('threadCount: $threadCount, ')
          ..write('selectedAccessoryIdsJson: $selectedAccessoryIdsJson, ')
          ..write('selectedAdditionIdsJson: $selectedAdditionIdsJson, ')
          ..write('manualAdjustment: $manualAdjustment, ')
          ..write('notes: $notes, ')
          ..write('finalCost: $finalCost, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, Order> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _sourceTypeMeta =
      const VerificationMeta('sourceType');
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
      'source_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _productTypeIdMeta =
      const VerificationMeta('productTypeId');
  @override
  late final GeneratedColumn<String> productTypeId = GeneratedColumn<String>(
      'product_type_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES product_types (id)'));
  static const VerificationMeta _sizeIdMeta = const VerificationMeta('sizeId');
  @override
  late final GeneratedColumn<String> sizeId = GeneratedColumn<String>(
      'size_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES sizes (id)'));
  static const VerificationMeta _threadTypeIdMeta =
      const VerificationMeta('threadTypeId');
  @override
  late final GeneratedColumn<String> threadTypeId = GeneratedColumn<String>(
      'thread_type_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES thread_types (id)'));
  static const VerificationMeta _threadCountMeta =
      const VerificationMeta('threadCount');
  @override
  late final GeneratedColumn<int> threadCount = GeneratedColumn<int>(
      'thread_count', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _selectedAccessoryIdsJsonMeta =
      const VerificationMeta('selectedAccessoryIdsJson');
  @override
  late final GeneratedColumn<String> selectedAccessoryIdsJson =
      GeneratedColumn<String>('selected_accessory_ids_json', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _selectedAdditionIdsJsonMeta =
      const VerificationMeta('selectedAdditionIdsJson');
  @override
  late final GeneratedColumn<String> selectedAdditionIdsJson =
      GeneratedColumn<String>('selected_addition_ids_json', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _manualAdjustmentMeta =
      const VerificationMeta('manualAdjustment');
  @override
  late final GeneratedColumn<double> manualAdjustment = GeneratedColumn<double>(
      'manual_adjustment', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _baseCostMeta =
      const VerificationMeta('baseCost');
  @override
  late final GeneratedColumn<double> baseCost = GeneratedColumn<double>(
      'base_cost', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _finalCostMeta =
      const VerificationMeta('finalCost');
  @override
  late final GeneratedColumn<double> finalCost = GeneratedColumn<double>(
      'final_cost', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _paymentStatusMeta =
      const VerificationMeta('paymentStatus');
  @override
  late final GeneratedColumn<String> paymentStatus = GeneratedColumn<String>(
      'payment_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('not_paid'));
  static const VerificationMeta _orderStatusMeta =
      const VerificationMeta('orderStatus');
  @override
  late final GeneratedColumn<String> orderStatus = GeneratedColumn<String>(
      'order_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('new'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        createdBy,
        updatedBy,
        syncStatus,
        sourceType,
        description,
        notes,
        productTypeId,
        sizeId,
        threadTypeId,
        threadCount,
        selectedAccessoryIdsJson,
        selectedAdditionIdsJson,
        manualAdjustment,
        baseCost,
        finalCost,
        paymentStatus,
        orderStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(Insertable<Order> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('source_type')) {
      context.handle(
          _sourceTypeMeta,
          sourceType.isAcceptableOrUnknown(
              data['source_type']!, _sourceTypeMeta));
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('product_type_id')) {
      context.handle(
          _productTypeIdMeta,
          productTypeId.isAcceptableOrUnknown(
              data['product_type_id']!, _productTypeIdMeta));
    }
    if (data.containsKey('size_id')) {
      context.handle(_sizeIdMeta,
          sizeId.isAcceptableOrUnknown(data['size_id']!, _sizeIdMeta));
    }
    if (data.containsKey('thread_type_id')) {
      context.handle(
          _threadTypeIdMeta,
          threadTypeId.isAcceptableOrUnknown(
              data['thread_type_id']!, _threadTypeIdMeta));
    }
    if (data.containsKey('thread_count')) {
      context.handle(
          _threadCountMeta,
          threadCount.isAcceptableOrUnknown(
              data['thread_count']!, _threadCountMeta));
    }
    if (data.containsKey('selected_accessory_ids_json')) {
      context.handle(
          _selectedAccessoryIdsJsonMeta,
          selectedAccessoryIdsJson.isAcceptableOrUnknown(
              data['selected_accessory_ids_json']!,
              _selectedAccessoryIdsJsonMeta));
    }
    if (data.containsKey('selected_addition_ids_json')) {
      context.handle(
          _selectedAdditionIdsJsonMeta,
          selectedAdditionIdsJson.isAcceptableOrUnknown(
              data['selected_addition_ids_json']!,
              _selectedAdditionIdsJsonMeta));
    }
    if (data.containsKey('manual_adjustment')) {
      context.handle(
          _manualAdjustmentMeta,
          manualAdjustment.isAcceptableOrUnknown(
              data['manual_adjustment']!, _manualAdjustmentMeta));
    }
    if (data.containsKey('base_cost')) {
      context.handle(_baseCostMeta,
          baseCost.isAcceptableOrUnknown(data['base_cost']!, _baseCostMeta));
    }
    if (data.containsKey('final_cost')) {
      context.handle(_finalCostMeta,
          finalCost.isAcceptableOrUnknown(data['final_cost']!, _finalCostMeta));
    }
    if (data.containsKey('payment_status')) {
      context.handle(
          _paymentStatusMeta,
          paymentStatus.isAcceptableOrUnknown(
              data['payment_status']!, _paymentStatusMeta));
    }
    if (data.containsKey('order_status')) {
      context.handle(
          _orderStatusMeta,
          orderStatus.isAcceptableOrUnknown(
              data['order_status']!, _orderStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Order map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Order(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      sourceType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_type'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      productTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_type_id']),
      sizeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}size_id']),
      threadTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thread_type_id']),
      threadCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}thread_count']),
      selectedAccessoryIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}selected_accessory_ids_json']),
      selectedAdditionIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}selected_addition_ids_json']),
      manualAdjustment: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}manual_adjustment']),
      baseCost: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}base_cost']),
      finalCost: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}final_cost']),
      paymentStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_status'])!,
      orderStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order_status'])!,
    );
  }

  @override
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }
}

class Order extends DataClass implements Insertable<Order> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String sourceType;
  final String description;
  final String notes;
  final String? productTypeId;
  final String? sizeId;
  final String? threadTypeId;
  final int? threadCount;
  final String? selectedAccessoryIdsJson;
  final String? selectedAdditionIdsJson;
  final double? manualAdjustment;
  final double? baseCost;
  final double? finalCost;
  final String paymentStatus;
  final String orderStatus;
  const Order(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.sourceType,
      required this.description,
      required this.notes,
      this.productTypeId,
      this.sizeId,
      this.threadTypeId,
      this.threadCount,
      this.selectedAccessoryIdsJson,
      this.selectedAdditionIdsJson,
      this.manualAdjustment,
      this.baseCost,
      this.finalCost,
      required this.paymentStatus,
      required this.orderStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['source_type'] = Variable<String>(sourceType);
    map['description'] = Variable<String>(description);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || productTypeId != null) {
      map['product_type_id'] = Variable<String>(productTypeId);
    }
    if (!nullToAbsent || sizeId != null) {
      map['size_id'] = Variable<String>(sizeId);
    }
    if (!nullToAbsent || threadTypeId != null) {
      map['thread_type_id'] = Variable<String>(threadTypeId);
    }
    if (!nullToAbsent || threadCount != null) {
      map['thread_count'] = Variable<int>(threadCount);
    }
    if (!nullToAbsent || selectedAccessoryIdsJson != null) {
      map['selected_accessory_ids_json'] =
          Variable<String>(selectedAccessoryIdsJson);
    }
    if (!nullToAbsent || selectedAdditionIdsJson != null) {
      map['selected_addition_ids_json'] =
          Variable<String>(selectedAdditionIdsJson);
    }
    if (!nullToAbsent || manualAdjustment != null) {
      map['manual_adjustment'] = Variable<double>(manualAdjustment);
    }
    if (!nullToAbsent || baseCost != null) {
      map['base_cost'] = Variable<double>(baseCost);
    }
    if (!nullToAbsent || finalCost != null) {
      map['final_cost'] = Variable<double>(finalCost);
    }
    map['payment_status'] = Variable<String>(paymentStatus);
    map['order_status'] = Variable<String>(orderStatus);
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      sourceType: Value(sourceType),
      description: Value(description),
      notes: Value(notes),
      productTypeId: productTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(productTypeId),
      sizeId:
          sizeId == null && nullToAbsent ? const Value.absent() : Value(sizeId),
      threadTypeId: threadTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(threadTypeId),
      threadCount: threadCount == null && nullToAbsent
          ? const Value.absent()
          : Value(threadCount),
      selectedAccessoryIdsJson: selectedAccessoryIdsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedAccessoryIdsJson),
      selectedAdditionIdsJson: selectedAdditionIdsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(selectedAdditionIdsJson),
      manualAdjustment: manualAdjustment == null && nullToAbsent
          ? const Value.absent()
          : Value(manualAdjustment),
      baseCost: baseCost == null && nullToAbsent
          ? const Value.absent()
          : Value(baseCost),
      finalCost: finalCost == null && nullToAbsent
          ? const Value.absent()
          : Value(finalCost),
      paymentStatus: Value(paymentStatus),
      orderStatus: Value(orderStatus),
    );
  }

  factory Order.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Order(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      description: serializer.fromJson<String>(json['description']),
      notes: serializer.fromJson<String>(json['notes']),
      productTypeId: serializer.fromJson<String?>(json['productTypeId']),
      sizeId: serializer.fromJson<String?>(json['sizeId']),
      threadTypeId: serializer.fromJson<String?>(json['threadTypeId']),
      threadCount: serializer.fromJson<int?>(json['threadCount']),
      selectedAccessoryIdsJson:
          serializer.fromJson<String?>(json['selectedAccessoryIdsJson']),
      selectedAdditionIdsJson:
          serializer.fromJson<String?>(json['selectedAdditionIdsJson']),
      manualAdjustment: serializer.fromJson<double?>(json['manualAdjustment']),
      baseCost: serializer.fromJson<double?>(json['baseCost']),
      finalCost: serializer.fromJson<double?>(json['finalCost']),
      paymentStatus: serializer.fromJson<String>(json['paymentStatus']),
      orderStatus: serializer.fromJson<String>(json['orderStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'sourceType': serializer.toJson<String>(sourceType),
      'description': serializer.toJson<String>(description),
      'notes': serializer.toJson<String>(notes),
      'productTypeId': serializer.toJson<String?>(productTypeId),
      'sizeId': serializer.toJson<String?>(sizeId),
      'threadTypeId': serializer.toJson<String?>(threadTypeId),
      'threadCount': serializer.toJson<int?>(threadCount),
      'selectedAccessoryIdsJson':
          serializer.toJson<String?>(selectedAccessoryIdsJson),
      'selectedAdditionIdsJson':
          serializer.toJson<String?>(selectedAdditionIdsJson),
      'manualAdjustment': serializer.toJson<double?>(manualAdjustment),
      'baseCost': serializer.toJson<double?>(baseCost),
      'finalCost': serializer.toJson<double?>(finalCost),
      'paymentStatus': serializer.toJson<String>(paymentStatus),
      'orderStatus': serializer.toJson<String>(orderStatus),
    };
  }

  Order copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? sourceType,
          String? description,
          String? notes,
          Value<String?> productTypeId = const Value.absent(),
          Value<String?> sizeId = const Value.absent(),
          Value<String?> threadTypeId = const Value.absent(),
          Value<int?> threadCount = const Value.absent(),
          Value<String?> selectedAccessoryIdsJson = const Value.absent(),
          Value<String?> selectedAdditionIdsJson = const Value.absent(),
          Value<double?> manualAdjustment = const Value.absent(),
          Value<double?> baseCost = const Value.absent(),
          Value<double?> finalCost = const Value.absent(),
          String? paymentStatus,
          String? orderStatus}) =>
      Order(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        sourceType: sourceType ?? this.sourceType,
        description: description ?? this.description,
        notes: notes ?? this.notes,
        productTypeId:
            productTypeId.present ? productTypeId.value : this.productTypeId,
        sizeId: sizeId.present ? sizeId.value : this.sizeId,
        threadTypeId:
            threadTypeId.present ? threadTypeId.value : this.threadTypeId,
        threadCount: threadCount.present ? threadCount.value : this.threadCount,
        selectedAccessoryIdsJson: selectedAccessoryIdsJson.present
            ? selectedAccessoryIdsJson.value
            : this.selectedAccessoryIdsJson,
        selectedAdditionIdsJson: selectedAdditionIdsJson.present
            ? selectedAdditionIdsJson.value
            : this.selectedAdditionIdsJson,
        manualAdjustment: manualAdjustment.present
            ? manualAdjustment.value
            : this.manualAdjustment,
        baseCost: baseCost.present ? baseCost.value : this.baseCost,
        finalCost: finalCost.present ? finalCost.value : this.finalCost,
        paymentStatus: paymentStatus ?? this.paymentStatus,
        orderStatus: orderStatus ?? this.orderStatus,
      );
  Order copyWithCompanion(OrdersCompanion data) {
    return Order(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      sourceType:
          data.sourceType.present ? data.sourceType.value : this.sourceType,
      description:
          data.description.present ? data.description.value : this.description,
      notes: data.notes.present ? data.notes.value : this.notes,
      productTypeId: data.productTypeId.present
          ? data.productTypeId.value
          : this.productTypeId,
      sizeId: data.sizeId.present ? data.sizeId.value : this.sizeId,
      threadTypeId: data.threadTypeId.present
          ? data.threadTypeId.value
          : this.threadTypeId,
      threadCount:
          data.threadCount.present ? data.threadCount.value : this.threadCount,
      selectedAccessoryIdsJson: data.selectedAccessoryIdsJson.present
          ? data.selectedAccessoryIdsJson.value
          : this.selectedAccessoryIdsJson,
      selectedAdditionIdsJson: data.selectedAdditionIdsJson.present
          ? data.selectedAdditionIdsJson.value
          : this.selectedAdditionIdsJson,
      manualAdjustment: data.manualAdjustment.present
          ? data.manualAdjustment.value
          : this.manualAdjustment,
      baseCost: data.baseCost.present ? data.baseCost.value : this.baseCost,
      finalCost: data.finalCost.present ? data.finalCost.value : this.finalCost,
      paymentStatus: data.paymentStatus.present
          ? data.paymentStatus.value
          : this.paymentStatus,
      orderStatus:
          data.orderStatus.present ? data.orderStatus.value : this.orderStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Order(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('sourceType: $sourceType, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('sizeId: $sizeId, ')
          ..write('threadTypeId: $threadTypeId, ')
          ..write('threadCount: $threadCount, ')
          ..write('selectedAccessoryIdsJson: $selectedAccessoryIdsJson, ')
          ..write('selectedAdditionIdsJson: $selectedAdditionIdsJson, ')
          ..write('manualAdjustment: $manualAdjustment, ')
          ..write('baseCost: $baseCost, ')
          ..write('finalCost: $finalCost, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('orderStatus: $orderStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      createdAt,
      updatedAt,
      createdBy,
      updatedBy,
      syncStatus,
      sourceType,
      description,
      notes,
      productTypeId,
      sizeId,
      threadTypeId,
      threadCount,
      selectedAccessoryIdsJson,
      selectedAdditionIdsJson,
      manualAdjustment,
      baseCost,
      finalCost,
      paymentStatus,
      orderStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Order &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.sourceType == this.sourceType &&
          other.description == this.description &&
          other.notes == this.notes &&
          other.productTypeId == this.productTypeId &&
          other.sizeId == this.sizeId &&
          other.threadTypeId == this.threadTypeId &&
          other.threadCount == this.threadCount &&
          other.selectedAccessoryIdsJson == this.selectedAccessoryIdsJson &&
          other.selectedAdditionIdsJson == this.selectedAdditionIdsJson &&
          other.manualAdjustment == this.manualAdjustment &&
          other.baseCost == this.baseCost &&
          other.finalCost == this.finalCost &&
          other.paymentStatus == this.paymentStatus &&
          other.orderStatus == this.orderStatus);
}

class OrdersCompanion extends UpdateCompanion<Order> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> sourceType;
  final Value<String> description;
  final Value<String> notes;
  final Value<String?> productTypeId;
  final Value<String?> sizeId;
  final Value<String?> threadTypeId;
  final Value<int?> threadCount;
  final Value<String?> selectedAccessoryIdsJson;
  final Value<String?> selectedAdditionIdsJson;
  final Value<double?> manualAdjustment;
  final Value<double?> baseCost;
  final Value<double?> finalCost;
  final Value<String> paymentStatus;
  final Value<String> orderStatus;
  final Value<int> rowid;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.description = const Value.absent(),
    this.notes = const Value.absent(),
    this.productTypeId = const Value.absent(),
    this.sizeId = const Value.absent(),
    this.threadTypeId = const Value.absent(),
    this.threadCount = const Value.absent(),
    this.selectedAccessoryIdsJson = const Value.absent(),
    this.selectedAdditionIdsJson = const Value.absent(),
    this.manualAdjustment = const Value.absent(),
    this.baseCost = const Value.absent(),
    this.finalCost = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.orderStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrdersCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String sourceType,
    required String description,
    this.notes = const Value.absent(),
    this.productTypeId = const Value.absent(),
    this.sizeId = const Value.absent(),
    this.threadTypeId = const Value.absent(),
    this.threadCount = const Value.absent(),
    this.selectedAccessoryIdsJson = const Value.absent(),
    this.selectedAdditionIdsJson = const Value.absent(),
    this.manualAdjustment = const Value.absent(),
    this.baseCost = const Value.absent(),
    this.finalCost = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.orderStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : sourceType = Value(sourceType),
        description = Value(description);
  static Insertable<Order> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? sourceType,
    Expression<String>? description,
    Expression<String>? notes,
    Expression<String>? productTypeId,
    Expression<String>? sizeId,
    Expression<String>? threadTypeId,
    Expression<int>? threadCount,
    Expression<String>? selectedAccessoryIdsJson,
    Expression<String>? selectedAdditionIdsJson,
    Expression<double>? manualAdjustment,
    Expression<double>? baseCost,
    Expression<double>? finalCost,
    Expression<String>? paymentStatus,
    Expression<String>? orderStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (sourceType != null) 'source_type': sourceType,
      if (description != null) 'description': description,
      if (notes != null) 'notes': notes,
      if (productTypeId != null) 'product_type_id': productTypeId,
      if (sizeId != null) 'size_id': sizeId,
      if (threadTypeId != null) 'thread_type_id': threadTypeId,
      if (threadCount != null) 'thread_count': threadCount,
      if (selectedAccessoryIdsJson != null)
        'selected_accessory_ids_json': selectedAccessoryIdsJson,
      if (selectedAdditionIdsJson != null)
        'selected_addition_ids_json': selectedAdditionIdsJson,
      if (manualAdjustment != null) 'manual_adjustment': manualAdjustment,
      if (baseCost != null) 'base_cost': baseCost,
      if (finalCost != null) 'final_cost': finalCost,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (orderStatus != null) 'order_status': orderStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrdersCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? sourceType,
      Value<String>? description,
      Value<String>? notes,
      Value<String?>? productTypeId,
      Value<String?>? sizeId,
      Value<String?>? threadTypeId,
      Value<int?>? threadCount,
      Value<String?>? selectedAccessoryIdsJson,
      Value<String?>? selectedAdditionIdsJson,
      Value<double?>? manualAdjustment,
      Value<double?>? baseCost,
      Value<double?>? finalCost,
      Value<String>? paymentStatus,
      Value<String>? orderStatus,
      Value<int>? rowid}) {
    return OrdersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      sourceType: sourceType ?? this.sourceType,
      description: description ?? this.description,
      notes: notes ?? this.notes,
      productTypeId: productTypeId ?? this.productTypeId,
      sizeId: sizeId ?? this.sizeId,
      threadTypeId: threadTypeId ?? this.threadTypeId,
      threadCount: threadCount ?? this.threadCount,
      selectedAccessoryIdsJson:
          selectedAccessoryIdsJson ?? this.selectedAccessoryIdsJson,
      selectedAdditionIdsJson:
          selectedAdditionIdsJson ?? this.selectedAdditionIdsJson,
      manualAdjustment: manualAdjustment ?? this.manualAdjustment,
      baseCost: baseCost ?? this.baseCost,
      finalCost: finalCost ?? this.finalCost,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      orderStatus: orderStatus ?? this.orderStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (productTypeId.present) {
      map['product_type_id'] = Variable<String>(productTypeId.value);
    }
    if (sizeId.present) {
      map['size_id'] = Variable<String>(sizeId.value);
    }
    if (threadTypeId.present) {
      map['thread_type_id'] = Variable<String>(threadTypeId.value);
    }
    if (threadCount.present) {
      map['thread_count'] = Variable<int>(threadCount.value);
    }
    if (selectedAccessoryIdsJson.present) {
      map['selected_accessory_ids_json'] =
          Variable<String>(selectedAccessoryIdsJson.value);
    }
    if (selectedAdditionIdsJson.present) {
      map['selected_addition_ids_json'] =
          Variable<String>(selectedAdditionIdsJson.value);
    }
    if (manualAdjustment.present) {
      map['manual_adjustment'] = Variable<double>(manualAdjustment.value);
    }
    if (baseCost.present) {
      map['base_cost'] = Variable<double>(baseCost.value);
    }
    if (finalCost.present) {
      map['final_cost'] = Variable<double>(finalCost.value);
    }
    if (paymentStatus.present) {
      map['payment_status'] = Variable<String>(paymentStatus.value);
    }
    if (orderStatus.present) {
      map['order_status'] = Variable<String>(orderStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('sourceType: $sourceType, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('productTypeId: $productTypeId, ')
          ..write('sizeId: $sizeId, ')
          ..write('threadTypeId: $threadTypeId, ')
          ..write('threadCount: $threadCount, ')
          ..write('selectedAccessoryIdsJson: $selectedAccessoryIdsJson, ')
          ..write('selectedAdditionIdsJson: $selectedAdditionIdsJson, ')
          ..write('manualAdjustment: $manualAdjustment, ')
          ..write('baseCost: $baseCost, ')
          ..write('finalCost: $finalCost, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('orderStatus: $orderStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MaterialsTable extends Materials
    with TableInfo<$MaterialsTable, Material> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaterialsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      clientDefault: generateAppId);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      clientDefault: DateTime.now);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedByMeta =
      const VerificationMeta('updatedBy');
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
      'updated_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local_only'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stockMeta = const VerificationMeta('stock');
  @override
  late final GeneratedColumn<double> stock = GeneratedColumn<double>(
      'stock', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _minStockMeta =
      const VerificationMeta('minStock');
  @override
  late final GeneratedColumn<double> minStock = GeneratedColumn<double>(
      'min_stock', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        createdAt,
        updatedAt,
        createdBy,
        updatedBy,
        syncStatus,
        name,
        type,
        color,
        unit,
        stock,
        minStock
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'materials';
  @override
  VerificationContext validateIntegrity(Insertable<Material> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('updated_by')) {
      context.handle(_updatedByMeta,
          updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('stock')) {
      context.handle(
          _stockMeta, stock.isAcceptableOrUnknown(data['stock']!, _stockMeta));
    }
    if (data.containsKey('min_stock')) {
      context.handle(_minStockMeta,
          minStock.isAcceptableOrUnknown(data['min_stock']!, _minStockMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Material map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Material(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      updatedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_by']),
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color']),
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      stock: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stock'])!,
      minStock: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}min_stock'])!,
    );
  }

  @override
  $MaterialsTable createAlias(String alias) {
    return $MaterialsTable(attachedDatabase, alias);
  }
}

class Material extends DataClass implements Insertable<Material> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String syncStatus;
  final String name;
  final String type;
  final String? color;
  final String unit;
  final double stock;
  final double minStock;
  const Material(
      {required this.id,
      required this.createdAt,
      required this.updatedAt,
      this.createdBy,
      this.updatedBy,
      required this.syncStatus,
      required this.name,
      required this.type,
      this.color,
      required this.unit,
      required this.stock,
      required this.minStock});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['unit'] = Variable<String>(unit);
    map['stock'] = Variable<double>(stock);
    map['min_stock'] = Variable<double>(minStock);
    return map;
  }

  MaterialsCompanion toCompanion(bool nullToAbsent) {
    return MaterialsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      syncStatus: Value(syncStatus),
      name: Value(name),
      type: Value(type),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      unit: Value(unit),
      stock: Value(stock),
      minStock: Value(minStock),
    );
  }

  factory Material.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Material(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      color: serializer.fromJson<String?>(json['color']),
      unit: serializer.fromJson<String>(json['unit']),
      stock: serializer.fromJson<double>(json['stock']),
      minStock: serializer.fromJson<double>(json['minStock']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'color': serializer.toJson<String?>(color),
      'unit': serializer.toJson<String>(unit),
      'stock': serializer.toJson<double>(stock),
      'minStock': serializer.toJson<double>(minStock),
    };
  }

  Material copyWith(
          {String? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> createdBy = const Value.absent(),
          Value<String?> updatedBy = const Value.absent(),
          String? syncStatus,
          String? name,
          String? type,
          Value<String?> color = const Value.absent(),
          String? unit,
          double? stock,
          double? minStock}) =>
      Material(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
        syncStatus: syncStatus ?? this.syncStatus,
        name: name ?? this.name,
        type: type ?? this.type,
        color: color.present ? color.value : this.color,
        unit: unit ?? this.unit,
        stock: stock ?? this.stock,
        minStock: minStock ?? this.minStock,
      );
  Material copyWithCompanion(MaterialsCompanion data) {
    return Material(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      color: data.color.present ? data.color.value : this.color,
      unit: data.unit.present ? data.unit.value : this.unit,
      stock: data.stock.present ? data.stock.value : this.stock,
      minStock: data.minStock.present ? data.minStock.value : this.minStock,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Material(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('color: $color, ')
          ..write('unit: $unit, ')
          ..write('stock: $stock, ')
          ..write('minStock: $minStock')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, updatedAt, createdBy,
      updatedBy, syncStatus, name, type, color, unit, stock, minStock);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Material &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.type == this.type &&
          other.color == this.color &&
          other.unit == this.unit &&
          other.stock == this.stock &&
          other.minStock == this.minStock);
}

class MaterialsCompanion extends UpdateCompanion<Material> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String> syncStatus;
  final Value<String> name;
  final Value<String> type;
  final Value<String?> color;
  final Value<String> unit;
  final Value<double> stock;
  final Value<double> minStock;
  final Value<int> rowid;
  const MaterialsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.color = const Value.absent(),
    this.unit = const Value.absent(),
    this.stock = const Value.absent(),
    this.minStock = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MaterialsCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.syncStatus = const Value.absent(),
    required String name,
    required String type,
    this.color = const Value.absent(),
    required String unit,
    this.stock = const Value.absent(),
    this.minStock = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : name = Value(name),
        type = Value(type),
        unit = Value(unit);
  static Insertable<Material> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? syncStatus,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? color,
    Expression<String>? unit,
    Expression<double>? stock,
    Expression<double>? minStock,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (color != null) 'color': color,
      if (unit != null) 'unit': unit,
      if (stock != null) 'stock': stock,
      if (minStock != null) 'min_stock': minStock,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MaterialsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? createdBy,
      Value<String?>? updatedBy,
      Value<String>? syncStatus,
      Value<String>? name,
      Value<String>? type,
      Value<String?>? color,
      Value<String>? unit,
      Value<double>? stock,
      Value<double>? minStock,
      Value<int>? rowid}) {
    return MaterialsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      type: type ?? this.type,
      color: color ?? this.color,
      unit: unit ?? this.unit,
      stock: stock ?? this.stock,
      minStock: minStock ?? this.minStock,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (stock.present) {
      map['stock'] = Variable<double>(stock.value);
    }
    if (minStock.present) {
      map['min_stock'] = Variable<double>(minStock.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaterialsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('color: $color, ')
          ..write('unit: $unit, ')
          ..write('stock: $stock, ')
          ..write('minStock: $minStock, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductTypesTable productTypes = $ProductTypesTable(this);
  late final $SizesTable sizes = $SizesTable(this);
  late final $ThreadTypesTable threadTypes = $ThreadTypesTable(this);
  late final $BasePricesTable basePrices = $BasePricesTable(this);
  late final $AccessoriesTable accessories = $AccessoriesTable(this);
  late final $AdditionsTable additions = $AdditionsTable(this);
  late final $TemplatesTable templates = $TemplatesTable(this);
  late final $OrdersTable orders = $OrdersTable(this);
  late final $MaterialsTable materials = $MaterialsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        productTypes,
        sizes,
        threadTypes,
        basePrices,
        accessories,
        additions,
        templates,
        orders,
        materials
      ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$ProductTypesTableCreateCompanionBuilder = ProductTypesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  Value<int> rowid,
});
typedef $$ProductTypesTableUpdateCompanionBuilder = ProductTypesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<int> rowid,
});

final class $$ProductTypesTableReferences
    extends BaseReferences<_$AppDatabase, $ProductTypesTable, ProductType> {
  $$ProductTypesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BasePricesTable, List<BasePrice>>
      _basePricesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.basePrices,
              aliasName: $_aliasNameGenerator(
                  db.productTypes.id, db.basePrices.productTypeId));

  $$BasePricesTableProcessedTableManager get basePricesRefs {
    final manager = $$BasePricesTableTableManager($_db, $_db.basePrices).filter(
        (f) => f.productTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_basePricesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AccessoriesTable, List<Accessory>>
      _accessoriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.accessories,
              aliasName: $_aliasNameGenerator(
                  db.productTypes.id, db.accessories.productTypeId));

  $$AccessoriesTableProcessedTableManager get accessoriesRefs {
    final manager = $$AccessoriesTableTableManager($_db, $_db.accessories)
        .filter(
            (f) => f.productTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_accessoriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AdditionsTable, List<Addition>>
      _additionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.additions,
              aliasName: $_aliasNameGenerator(
                  db.productTypes.id, db.additions.productTypeId));

  $$AdditionsTableProcessedTableManager get additionsRefs {
    final manager = $$AdditionsTableTableManager($_db, $_db.additions).filter(
        (f) => f.productTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_additionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TemplatesTable, List<Template>>
      _templatesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.templates,
              aliasName: $_aliasNameGenerator(
                  db.productTypes.id, db.templates.productTypeId));

  $$TemplatesTableProcessedTableManager get templatesRefs {
    final manager = $$TemplatesTableTableManager($_db, $_db.templates).filter(
        (f) => f.productTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_templatesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$OrdersTable, List<Order>> _ordersRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orders,
          aliasName: $_aliasNameGenerator(
              db.productTypes.id, db.orders.productTypeId));

  $$OrdersTableProcessedTableManager get ordersRefs {
    final manager = $$OrdersTableTableManager($_db, $_db.orders).filter(
        (f) => f.productTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ProductTypesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductTypesTable> {
  $$ProductTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  Expression<bool> basePricesRefs(
      Expression<bool> Function($$BasePricesTableFilterComposer f) f) {
    final $$BasePricesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.basePrices,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BasePricesTableFilterComposer(
              $db: $db,
              $table: $db.basePrices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> accessoriesRefs(
      Expression<bool> Function($$AccessoriesTableFilterComposer f) f) {
    final $$AccessoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.accessories,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AccessoriesTableFilterComposer(
              $db: $db,
              $table: $db.accessories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> additionsRefs(
      Expression<bool> Function($$AdditionsTableFilterComposer f) f) {
    final $$AdditionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.additions,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AdditionsTableFilterComposer(
              $db: $db,
              $table: $db.additions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> templatesRefs(
      Expression<bool> Function($$TemplatesTableFilterComposer f) f) {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.templates,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TemplatesTableFilterComposer(
              $db: $db,
              $table: $db.templates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ordersRefs(
      Expression<bool> Function($$OrdersTableFilterComposer f) f) {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orders,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableFilterComposer(
              $db: $db,
              $table: $db.orders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProductTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductTypesTable> {
  $$ProductTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$ProductTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductTypesTable> {
  $$ProductTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> basePricesRefs<T extends Object>(
      Expression<T> Function($$BasePricesTableAnnotationComposer a) f) {
    final $$BasePricesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.basePrices,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BasePricesTableAnnotationComposer(
              $db: $db,
              $table: $db.basePrices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> accessoriesRefs<T extends Object>(
      Expression<T> Function($$AccessoriesTableAnnotationComposer a) f) {
    final $$AccessoriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.accessories,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AccessoriesTableAnnotationComposer(
              $db: $db,
              $table: $db.accessories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> additionsRefs<T extends Object>(
      Expression<T> Function($$AdditionsTableAnnotationComposer a) f) {
    final $$AdditionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.additions,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AdditionsTableAnnotationComposer(
              $db: $db,
              $table: $db.additions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> templatesRefs<T extends Object>(
      Expression<T> Function($$TemplatesTableAnnotationComposer a) f) {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.templates,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TemplatesTableAnnotationComposer(
              $db: $db,
              $table: $db.templates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ordersRefs<T extends Object>(
      Expression<T> Function($$OrdersTableAnnotationComposer a) f) {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orders,
        getReferencedColumn: (t) => t.productTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.orders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ProductTypesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProductTypesTable,
    ProductType,
    $$ProductTypesTableFilterComposer,
    $$ProductTypesTableOrderingComposer,
    $$ProductTypesTableAnnotationComposer,
    $$ProductTypesTableCreateCompanionBuilder,
    $$ProductTypesTableUpdateCompanionBuilder,
    (ProductType, $$ProductTypesTableReferences),
    ProductType,
    PrefetchHooks Function(
        {bool basePricesRefs,
        bool accessoriesRefs,
        bool additionsRefs,
        bool templatesRefs,
        bool ordersRefs})> {
  $$ProductTypesTableTableManager(_$AppDatabase db, $ProductTypesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProductTypesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProductTypesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ProductTypesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {basePricesRefs = false,
              accessoriesRefs = false,
              additionsRefs = false,
              templatesRefs = false,
              ordersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (basePricesRefs) db.basePrices,
                if (accessoriesRefs) db.accessories,
                if (additionsRefs) db.additions,
                if (templatesRefs) db.templates,
                if (ordersRefs) db.orders
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (basePricesRefs)
                    await $_getPrefetchedData<ProductType, $ProductTypesTable,
                            BasePrice>(
                        currentTable: table,
                        referencedTable: $$ProductTypesTableReferences
                            ._basePricesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductTypesTableReferences(db, table, p0)
                                .basePricesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productTypeId == item.id),
                        typedResults: items),
                  if (accessoriesRefs)
                    await $_getPrefetchedData<ProductType, $ProductTypesTable,
                            Accessory>(
                        currentTable: table,
                        referencedTable: $$ProductTypesTableReferences
                            ._accessoriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductTypesTableReferences(db, table, p0)
                                .accessoriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productTypeId == item.id),
                        typedResults: items),
                  if (additionsRefs)
                    await $_getPrefetchedData<ProductType, $ProductTypesTable,
                            Addition>(
                        currentTable: table,
                        referencedTable: $$ProductTypesTableReferences
                            ._additionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductTypesTableReferences(db, table, p0)
                                .additionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productTypeId == item.id),
                        typedResults: items),
                  if (templatesRefs)
                    await $_getPrefetchedData<ProductType, $ProductTypesTable,
                            Template>(
                        currentTable: table,
                        referencedTable: $$ProductTypesTableReferences
                            ._templatesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductTypesTableReferences(db, table, p0)
                                .templatesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productTypeId == item.id),
                        typedResults: items),
                  if (ordersRefs)
                    await $_getPrefetchedData<ProductType, $ProductTypesTable,
                            Order>(
                        currentTable: table,
                        referencedTable:
                            $$ProductTypesTableReferences._ordersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ProductTypesTableReferences(db, table, p0)
                                .ordersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.productTypeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ProductTypesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProductTypesTable,
    ProductType,
    $$ProductTypesTableFilterComposer,
    $$ProductTypesTableOrderingComposer,
    $$ProductTypesTableAnnotationComposer,
    $$ProductTypesTableCreateCompanionBuilder,
    $$ProductTypesTableUpdateCompanionBuilder,
    (ProductType, $$ProductTypesTableReferences),
    ProductType,
    PrefetchHooks Function(
        {bool basePricesRefs,
        bool accessoriesRefs,
        bool additionsRefs,
        bool templatesRefs,
        bool ordersRefs})>;
typedef $$SizesTableCreateCompanionBuilder = SizesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  Value<int> rowid,
});
typedef $$SizesTableUpdateCompanionBuilder = SizesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<int> rowid,
});

final class $$SizesTableReferences
    extends BaseReferences<_$AppDatabase, $SizesTable, Size> {
  $$SizesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BasePricesTable, List<BasePrice>>
      _basePricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.basePrices,
          aliasName: $_aliasNameGenerator(db.sizes.id, db.basePrices.sizeId));

  $$BasePricesTableProcessedTableManager get basePricesRefs {
    final manager = $$BasePricesTableTableManager($_db, $_db.basePrices)
        .filter((f) => f.sizeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_basePricesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TemplatesTable, List<Template>>
      _templatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.templates,
          aliasName: $_aliasNameGenerator(db.sizes.id, db.templates.sizeId));

  $$TemplatesTableProcessedTableManager get templatesRefs {
    final manager = $$TemplatesTableTableManager($_db, $_db.templates)
        .filter((f) => f.sizeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_templatesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$OrdersTable, List<Order>> _ordersRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orders,
          aliasName: $_aliasNameGenerator(db.sizes.id, db.orders.sizeId));

  $$OrdersTableProcessedTableManager get ordersRefs {
    final manager = $$OrdersTableTableManager($_db, $_db.orders)
        .filter((f) => f.sizeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SizesTableFilterComposer extends Composer<_$AppDatabase, $SizesTable> {
  $$SizesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  Expression<bool> basePricesRefs(
      Expression<bool> Function($$BasePricesTableFilterComposer f) f) {
    final $$BasePricesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.basePrices,
        getReferencedColumn: (t) => t.sizeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BasePricesTableFilterComposer(
              $db: $db,
              $table: $db.basePrices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> templatesRefs(
      Expression<bool> Function($$TemplatesTableFilterComposer f) f) {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.templates,
        getReferencedColumn: (t) => t.sizeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TemplatesTableFilterComposer(
              $db: $db,
              $table: $db.templates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ordersRefs(
      Expression<bool> Function($$OrdersTableFilterComposer f) f) {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orders,
        getReferencedColumn: (t) => t.sizeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableFilterComposer(
              $db: $db,
              $table: $db.orders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SizesTableOrderingComposer
    extends Composer<_$AppDatabase, $SizesTable> {
  $$SizesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$SizesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SizesTable> {
  $$SizesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> basePricesRefs<T extends Object>(
      Expression<T> Function($$BasePricesTableAnnotationComposer a) f) {
    final $$BasePricesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.basePrices,
        getReferencedColumn: (t) => t.sizeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BasePricesTableAnnotationComposer(
              $db: $db,
              $table: $db.basePrices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> templatesRefs<T extends Object>(
      Expression<T> Function($$TemplatesTableAnnotationComposer a) f) {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.templates,
        getReferencedColumn: (t) => t.sizeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TemplatesTableAnnotationComposer(
              $db: $db,
              $table: $db.templates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ordersRefs<T extends Object>(
      Expression<T> Function($$OrdersTableAnnotationComposer a) f) {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orders,
        getReferencedColumn: (t) => t.sizeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.orders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SizesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SizesTable,
    Size,
    $$SizesTableFilterComposer,
    $$SizesTableOrderingComposer,
    $$SizesTableAnnotationComposer,
    $$SizesTableCreateCompanionBuilder,
    $$SizesTableUpdateCompanionBuilder,
    (Size, $$SizesTableReferences),
    Size,
    PrefetchHooks Function(
        {bool basePricesRefs, bool templatesRefs, bool ordersRefs})> {
  $$SizesTableTableManager(_$AppDatabase db, $SizesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SizesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SizesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SizesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SizesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            Value<int> rowid = const Value.absent(),
          }) =>
              SizesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$SizesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {basePricesRefs = false,
              templatesRefs = false,
              ordersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (basePricesRefs) db.basePrices,
                if (templatesRefs) db.templates,
                if (ordersRefs) db.orders
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (basePricesRefs)
                    await $_getPrefetchedData<Size, $SizesTable, BasePrice>(
                        currentTable: table,
                        referencedTable:
                            $$SizesTableReferences._basePricesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SizesTableReferences(db, table, p0)
                                .basePricesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.sizeId == item.id),
                        typedResults: items),
                  if (templatesRefs)
                    await $_getPrefetchedData<Size, $SizesTable, Template>(
                        currentTable: table,
                        referencedTable:
                            $$SizesTableReferences._templatesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SizesTableReferences(db, table, p0).templatesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.sizeId == item.id),
                        typedResults: items),
                  if (ordersRefs)
                    await $_getPrefetchedData<Size, $SizesTable, Order>(
                        currentTable: table,
                        referencedTable:
                            $$SizesTableReferences._ordersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SizesTableReferences(db, table, p0).ordersRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.sizeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SizesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SizesTable,
    Size,
    $$SizesTableFilterComposer,
    $$SizesTableOrderingComposer,
    $$SizesTableAnnotationComposer,
    $$SizesTableCreateCompanionBuilder,
    $$SizesTableUpdateCompanionBuilder,
    (Size, $$SizesTableReferences),
    Size,
    PrefetchHooks Function(
        {bool basePricesRefs, bool templatesRefs, bool ordersRefs})>;
typedef $$ThreadTypesTableCreateCompanionBuilder = ThreadTypesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  Value<int> rowid,
});
typedef $$ThreadTypesTableUpdateCompanionBuilder = ThreadTypesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<int> rowid,
});

final class $$ThreadTypesTableReferences
    extends BaseReferences<_$AppDatabase, $ThreadTypesTable, ThreadType> {
  $$ThreadTypesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BasePricesTable, List<BasePrice>>
      _basePricesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.basePrices,
              aliasName: $_aliasNameGenerator(
                  db.threadTypes.id, db.basePrices.threadTypeId));

  $$BasePricesTableProcessedTableManager get basePricesRefs {
    final manager = $$BasePricesTableTableManager($_db, $_db.basePrices).filter(
        (f) => f.threadTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_basePricesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TemplatesTable, List<Template>>
      _templatesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.templates,
              aliasName: $_aliasNameGenerator(
                  db.threadTypes.id, db.templates.threadTypeId));

  $$TemplatesTableProcessedTableManager get templatesRefs {
    final manager = $$TemplatesTableTableManager($_db, $_db.templates).filter(
        (f) => f.threadTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_templatesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$OrdersTable, List<Order>> _ordersRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orders,
          aliasName:
              $_aliasNameGenerator(db.threadTypes.id, db.orders.threadTypeId));

  $$OrdersTableProcessedTableManager get ordersRefs {
    final manager = $$OrdersTableTableManager($_db, $_db.orders).filter(
        (f) => f.threadTypeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ThreadTypesTableFilterComposer
    extends Composer<_$AppDatabase, $ThreadTypesTable> {
  $$ThreadTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  Expression<bool> basePricesRefs(
      Expression<bool> Function($$BasePricesTableFilterComposer f) f) {
    final $$BasePricesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.basePrices,
        getReferencedColumn: (t) => t.threadTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BasePricesTableFilterComposer(
              $db: $db,
              $table: $db.basePrices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> templatesRefs(
      Expression<bool> Function($$TemplatesTableFilterComposer f) f) {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.templates,
        getReferencedColumn: (t) => t.threadTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TemplatesTableFilterComposer(
              $db: $db,
              $table: $db.templates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ordersRefs(
      Expression<bool> Function($$OrdersTableFilterComposer f) f) {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orders,
        getReferencedColumn: (t) => t.threadTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableFilterComposer(
              $db: $db,
              $table: $db.orders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ThreadTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $ThreadTypesTable> {
  $$ThreadTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$ThreadTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThreadTypesTable> {
  $$ThreadTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> basePricesRefs<T extends Object>(
      Expression<T> Function($$BasePricesTableAnnotationComposer a) f) {
    final $$BasePricesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.basePrices,
        getReferencedColumn: (t) => t.threadTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BasePricesTableAnnotationComposer(
              $db: $db,
              $table: $db.basePrices,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> templatesRefs<T extends Object>(
      Expression<T> Function($$TemplatesTableAnnotationComposer a) f) {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.templates,
        getReferencedColumn: (t) => t.threadTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TemplatesTableAnnotationComposer(
              $db: $db,
              $table: $db.templates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ordersRefs<T extends Object>(
      Expression<T> Function($$OrdersTableAnnotationComposer a) f) {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.orders,
        getReferencedColumn: (t) => t.threadTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$OrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.orders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ThreadTypesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ThreadTypesTable,
    ThreadType,
    $$ThreadTypesTableFilterComposer,
    $$ThreadTypesTableOrderingComposer,
    $$ThreadTypesTableAnnotationComposer,
    $$ThreadTypesTableCreateCompanionBuilder,
    $$ThreadTypesTableUpdateCompanionBuilder,
    (ThreadType, $$ThreadTypesTableReferences),
    ThreadType,
    PrefetchHooks Function(
        {bool basePricesRefs, bool templatesRefs, bool ordersRefs})> {
  $$ThreadTypesTableTableManager(_$AppDatabase db, $ThreadTypesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThreadTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThreadTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ThreadTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ThreadTypesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            Value<int> rowid = const Value.absent(),
          }) =>
              ThreadTypesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ThreadTypesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {basePricesRefs = false,
              templatesRefs = false,
              ordersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (basePricesRefs) db.basePrices,
                if (templatesRefs) db.templates,
                if (ordersRefs) db.orders
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (basePricesRefs)
                    await $_getPrefetchedData<ThreadType, $ThreadTypesTable,
                            BasePrice>(
                        currentTable: table,
                        referencedTable: $$ThreadTypesTableReferences
                            ._basePricesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ThreadTypesTableReferences(db, table, p0)
                                .basePricesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.threadTypeId == item.id),
                        typedResults: items),
                  if (templatesRefs)
                    await $_getPrefetchedData<ThreadType, $ThreadTypesTable,
                            Template>(
                        currentTable: table,
                        referencedTable: $$ThreadTypesTableReferences
                            ._templatesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ThreadTypesTableReferences(db, table, p0)
                                .templatesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.threadTypeId == item.id),
                        typedResults: items),
                  if (ordersRefs)
                    await $_getPrefetchedData<ThreadType, $ThreadTypesTable,
                            Order>(
                        currentTable: table,
                        referencedTable:
                            $$ThreadTypesTableReferences._ordersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ThreadTypesTableReferences(db, table, p0)
                                .ordersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.threadTypeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ThreadTypesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ThreadTypesTable,
    ThreadType,
    $$ThreadTypesTableFilterComposer,
    $$ThreadTypesTableOrderingComposer,
    $$ThreadTypesTableAnnotationComposer,
    $$ThreadTypesTableCreateCompanionBuilder,
    $$ThreadTypesTableUpdateCompanionBuilder,
    (ThreadType, $$ThreadTypesTableReferences),
    ThreadType,
    PrefetchHooks Function(
        {bool basePricesRefs, bool templatesRefs, bool ordersRefs})>;
typedef $$BasePricesTableCreateCompanionBuilder = BasePricesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String productTypeId,
  required String sizeId,
  required String threadTypeId,
  required double baseCost,
  Value<int> rowid,
});
typedef $$BasePricesTableUpdateCompanionBuilder = BasePricesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> productTypeId,
  Value<String> sizeId,
  Value<String> threadTypeId,
  Value<double> baseCost,
  Value<int> rowid,
});

final class $$BasePricesTableReferences
    extends BaseReferences<_$AppDatabase, $BasePricesTable, BasePrice> {
  $$BasePricesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductTypesTable _productTypeIdTable(_$AppDatabase db) =>
      db.productTypes.createAlias($_aliasNameGenerator(
          db.basePrices.productTypeId, db.productTypes.id));

  $$ProductTypesTableProcessedTableManager get productTypeId {
    final $_column = $_itemColumn<String>('product_type_id')!;

    final manager = $$ProductTypesTableTableManager($_db, $_db.productTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SizesTable _sizeIdTable(_$AppDatabase db) => db.sizes
      .createAlias($_aliasNameGenerator(db.basePrices.sizeId, db.sizes.id));

  $$SizesTableProcessedTableManager get sizeId {
    final $_column = $_itemColumn<String>('size_id')!;

    final manager = $$SizesTableTableManager($_db, $_db.sizes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sizeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ThreadTypesTable _threadTypeIdTable(_$AppDatabase db) =>
      db.threadTypes.createAlias(
          $_aliasNameGenerator(db.basePrices.threadTypeId, db.threadTypes.id));

  $$ThreadTypesTableProcessedTableManager get threadTypeId {
    final $_column = $_itemColumn<String>('thread_type_id')!;

    final manager = $$ThreadTypesTableTableManager($_db, $_db.threadTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_threadTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$BasePricesTableFilterComposer
    extends Composer<_$AppDatabase, $BasePricesTable> {
  $$BasePricesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get baseCost => $composableBuilder(
      column: $table.baseCost, builder: (column) => ColumnFilters(column));

  $$ProductTypesTableFilterComposer get productTypeId {
    final $$ProductTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableFilterComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableFilterComposer get sizeId {
    final $$SizesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableFilterComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableFilterComposer get threadTypeId {
    final $$ThreadTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableFilterComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BasePricesTableOrderingComposer
    extends Composer<_$AppDatabase, $BasePricesTable> {
  $$BasePricesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get baseCost => $composableBuilder(
      column: $table.baseCost, builder: (column) => ColumnOrderings(column));

  $$ProductTypesTableOrderingComposer get productTypeId {
    final $$ProductTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableOrderingComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableOrderingComposer get sizeId {
    final $$SizesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableOrderingComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableOrderingComposer get threadTypeId {
    final $$ThreadTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableOrderingComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BasePricesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BasePricesTable> {
  $$BasePricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<double> get baseCost =>
      $composableBuilder(column: $table.baseCost, builder: (column) => column);

  $$ProductTypesTableAnnotationComposer get productTypeId {
    final $$ProductTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableAnnotationComposer get sizeId {
    final $$SizesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableAnnotationComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableAnnotationComposer get threadTypeId {
    final $$ThreadTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BasePricesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BasePricesTable,
    BasePrice,
    $$BasePricesTableFilterComposer,
    $$BasePricesTableOrderingComposer,
    $$BasePricesTableAnnotationComposer,
    $$BasePricesTableCreateCompanionBuilder,
    $$BasePricesTableUpdateCompanionBuilder,
    (BasePrice, $$BasePricesTableReferences),
    BasePrice,
    PrefetchHooks Function(
        {bool productTypeId, bool sizeId, bool threadTypeId})> {
  $$BasePricesTableTableManager(_$AppDatabase db, $BasePricesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BasePricesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BasePricesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BasePricesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> productTypeId = const Value.absent(),
            Value<String> sizeId = const Value.absent(),
            Value<String> threadTypeId = const Value.absent(),
            Value<double> baseCost = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BasePricesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            productTypeId: productTypeId,
            sizeId: sizeId,
            threadTypeId: threadTypeId,
            baseCost: baseCost,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String productTypeId,
            required String sizeId,
            required String threadTypeId,
            required double baseCost,
            Value<int> rowid = const Value.absent(),
          }) =>
              BasePricesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            productTypeId: productTypeId,
            sizeId: sizeId,
            threadTypeId: threadTypeId,
            baseCost: baseCost,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$BasePricesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {productTypeId = false, sizeId = false, threadTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productTypeId,
                    referencedTable:
                        $$BasePricesTableReferences._productTypeIdTable(db),
                    referencedColumn:
                        $$BasePricesTableReferences._productTypeIdTable(db).id,
                  ) as T;
                }
                if (sizeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sizeId,
                    referencedTable:
                        $$BasePricesTableReferences._sizeIdTable(db),
                    referencedColumn:
                        $$BasePricesTableReferences._sizeIdTable(db).id,
                  ) as T;
                }
                if (threadTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.threadTypeId,
                    referencedTable:
                        $$BasePricesTableReferences._threadTypeIdTable(db),
                    referencedColumn:
                        $$BasePricesTableReferences._threadTypeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$BasePricesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BasePricesTable,
    BasePrice,
    $$BasePricesTableFilterComposer,
    $$BasePricesTableOrderingComposer,
    $$BasePricesTableAnnotationComposer,
    $$BasePricesTableCreateCompanionBuilder,
    $$BasePricesTableUpdateCompanionBuilder,
    (BasePrice, $$BasePricesTableReferences),
    BasePrice,
    PrefetchHooks Function(
        {bool productTypeId, bool sizeId, bool threadTypeId})>;
typedef $$AccessoriesTableCreateCompanionBuilder = AccessoriesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  required double price,
  Value<String?> productTypeId,
  Value<int> rowid,
});
typedef $$AccessoriesTableUpdateCompanionBuilder = AccessoriesCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<double> price,
  Value<String?> productTypeId,
  Value<int> rowid,
});

final class $$AccessoriesTableReferences
    extends BaseReferences<_$AppDatabase, $AccessoriesTable, Accessory> {
  $$AccessoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductTypesTable _productTypeIdTable(_$AppDatabase db) =>
      db.productTypes.createAlias($_aliasNameGenerator(
          db.accessories.productTypeId, db.productTypes.id));

  $$ProductTypesTableProcessedTableManager? get productTypeId {
    final $_column = $_itemColumn<String>('product_type_id');
    if ($_column == null) return null;
    final manager = $$ProductTypesTableTableManager($_db, $_db.productTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AccessoriesTableFilterComposer
    extends Composer<_$AppDatabase, $AccessoriesTable> {
  $$AccessoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  $$ProductTypesTableFilterComposer get productTypeId {
    final $$ProductTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableFilterComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AccessoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AccessoriesTable> {
  $$AccessoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  $$ProductTypesTableOrderingComposer get productTypeId {
    final $$ProductTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableOrderingComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AccessoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccessoriesTable> {
  $$AccessoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  $$ProductTypesTableAnnotationComposer get productTypeId {
    final $$ProductTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AccessoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AccessoriesTable,
    Accessory,
    $$AccessoriesTableFilterComposer,
    $$AccessoriesTableOrderingComposer,
    $$AccessoriesTableAnnotationComposer,
    $$AccessoriesTableCreateCompanionBuilder,
    $$AccessoriesTableUpdateCompanionBuilder,
    (Accessory, $$AccessoriesTableReferences),
    Accessory,
    PrefetchHooks Function({bool productTypeId})> {
  $$AccessoriesTableTableManager(_$AppDatabase db, $AccessoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccessoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccessoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccessoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<String?> productTypeId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccessoriesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            price: price,
            productTypeId: productTypeId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            required double price,
            Value<String?> productTypeId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccessoriesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            price: price,
            productTypeId: productTypeId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AccessoriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({productTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productTypeId,
                    referencedTable:
                        $$AccessoriesTableReferences._productTypeIdTable(db),
                    referencedColumn:
                        $$AccessoriesTableReferences._productTypeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AccessoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AccessoriesTable,
    Accessory,
    $$AccessoriesTableFilterComposer,
    $$AccessoriesTableOrderingComposer,
    $$AccessoriesTableAnnotationComposer,
    $$AccessoriesTableCreateCompanionBuilder,
    $$AccessoriesTableUpdateCompanionBuilder,
    (Accessory, $$AccessoriesTableReferences),
    Accessory,
    PrefetchHooks Function({bool productTypeId})>;
typedef $$AdditionsTableCreateCompanionBuilder = AdditionsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  required double price,
  Value<String?> productTypeId,
  Value<int> rowid,
});
typedef $$AdditionsTableUpdateCompanionBuilder = AdditionsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<double> price,
  Value<String?> productTypeId,
  Value<int> rowid,
});

final class $$AdditionsTableReferences
    extends BaseReferences<_$AppDatabase, $AdditionsTable, Addition> {
  $$AdditionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductTypesTable _productTypeIdTable(_$AppDatabase db) =>
      db.productTypes.createAlias(
          $_aliasNameGenerator(db.additions.productTypeId, db.productTypes.id));

  $$ProductTypesTableProcessedTableManager? get productTypeId {
    final $_column = $_itemColumn<String>('product_type_id');
    if ($_column == null) return null;
    final manager = $$ProductTypesTableTableManager($_db, $_db.productTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AdditionsTableFilterComposer
    extends Composer<_$AppDatabase, $AdditionsTable> {
  $$AdditionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  $$ProductTypesTableFilterComposer get productTypeId {
    final $$ProductTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableFilterComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AdditionsTableOrderingComposer
    extends Composer<_$AppDatabase, $AdditionsTable> {
  $$AdditionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  $$ProductTypesTableOrderingComposer get productTypeId {
    final $$ProductTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableOrderingComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AdditionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AdditionsTable> {
  $$AdditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  $$ProductTypesTableAnnotationComposer get productTypeId {
    final $$ProductTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AdditionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AdditionsTable,
    Addition,
    $$AdditionsTableFilterComposer,
    $$AdditionsTableOrderingComposer,
    $$AdditionsTableAnnotationComposer,
    $$AdditionsTableCreateCompanionBuilder,
    $$AdditionsTableUpdateCompanionBuilder,
    (Addition, $$AdditionsTableReferences),
    Addition,
    PrefetchHooks Function({bool productTypeId})> {
  $$AdditionsTableTableManager(_$AppDatabase db, $AdditionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdditionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdditionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<String?> productTypeId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AdditionsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            price: price,
            productTypeId: productTypeId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            required double price,
            Value<String?> productTypeId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AdditionsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            price: price,
            productTypeId: productTypeId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AdditionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({productTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productTypeId,
                    referencedTable:
                        $$AdditionsTableReferences._productTypeIdTable(db),
                    referencedColumn:
                        $$AdditionsTableReferences._productTypeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AdditionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AdditionsTable,
    Addition,
    $$AdditionsTableFilterComposer,
    $$AdditionsTableOrderingComposer,
    $$AdditionsTableAnnotationComposer,
    $$AdditionsTableCreateCompanionBuilder,
    $$AdditionsTableUpdateCompanionBuilder,
    (Addition, $$AdditionsTableReferences),
    Addition,
    PrefetchHooks Function({bool productTypeId})>;
typedef $$TemplatesTableCreateCompanionBuilder = TemplatesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  required String productTypeId,
  required String sizeId,
  required String threadTypeId,
  Value<int> threadCount,
  Value<String> selectedAccessoryIdsJson,
  Value<String> selectedAdditionIdsJson,
  Value<double> manualAdjustment,
  Value<String> notes,
  required double finalCost,
  Value<int> rowid,
});
typedef $$TemplatesTableUpdateCompanionBuilder = TemplatesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<String> productTypeId,
  Value<String> sizeId,
  Value<String> threadTypeId,
  Value<int> threadCount,
  Value<String> selectedAccessoryIdsJson,
  Value<String> selectedAdditionIdsJson,
  Value<double> manualAdjustment,
  Value<String> notes,
  Value<double> finalCost,
  Value<int> rowid,
});

final class $$TemplatesTableReferences
    extends BaseReferences<_$AppDatabase, $TemplatesTable, Template> {
  $$TemplatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductTypesTable _productTypeIdTable(_$AppDatabase db) =>
      db.productTypes.createAlias(
          $_aliasNameGenerator(db.templates.productTypeId, db.productTypes.id));

  $$ProductTypesTableProcessedTableManager get productTypeId {
    final $_column = $_itemColumn<String>('product_type_id')!;

    final manager = $$ProductTypesTableTableManager($_db, $_db.productTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SizesTable _sizeIdTable(_$AppDatabase db) => db.sizes
      .createAlias($_aliasNameGenerator(db.templates.sizeId, db.sizes.id));

  $$SizesTableProcessedTableManager get sizeId {
    final $_column = $_itemColumn<String>('size_id')!;

    final manager = $$SizesTableTableManager($_db, $_db.sizes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sizeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ThreadTypesTable _threadTypeIdTable(_$AppDatabase db) =>
      db.threadTypes.createAlias(
          $_aliasNameGenerator(db.templates.threadTypeId, db.threadTypes.id));

  $$ThreadTypesTableProcessedTableManager get threadTypeId {
    final $_column = $_itemColumn<String>('thread_type_id')!;

    final manager = $$ThreadTypesTableTableManager($_db, $_db.threadTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_threadTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get threadCount => $composableBuilder(
      column: $table.threadCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAccessoryIdsJson => $composableBuilder(
      column: $table.selectedAccessoryIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAdditionIdsJson => $composableBuilder(
      column: $table.selectedAdditionIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get manualAdjustment => $composableBuilder(
      column: $table.manualAdjustment,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get finalCost => $composableBuilder(
      column: $table.finalCost, builder: (column) => ColumnFilters(column));

  $$ProductTypesTableFilterComposer get productTypeId {
    final $$ProductTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableFilterComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableFilterComposer get sizeId {
    final $$SizesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableFilterComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableFilterComposer get threadTypeId {
    final $$ThreadTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableFilterComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get threadCount => $composableBuilder(
      column: $table.threadCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAccessoryIdsJson => $composableBuilder(
      column: $table.selectedAccessoryIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAdditionIdsJson => $composableBuilder(
      column: $table.selectedAdditionIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get manualAdjustment => $composableBuilder(
      column: $table.manualAdjustment,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get finalCost => $composableBuilder(
      column: $table.finalCost, builder: (column) => ColumnOrderings(column));

  $$ProductTypesTableOrderingComposer get productTypeId {
    final $$ProductTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableOrderingComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableOrderingComposer get sizeId {
    final $$SizesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableOrderingComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableOrderingComposer get threadTypeId {
    final $$ThreadTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableOrderingComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get threadCount => $composableBuilder(
      column: $table.threadCount, builder: (column) => column);

  GeneratedColumn<String> get selectedAccessoryIdsJson => $composableBuilder(
      column: $table.selectedAccessoryIdsJson, builder: (column) => column);

  GeneratedColumn<String> get selectedAdditionIdsJson => $composableBuilder(
      column: $table.selectedAdditionIdsJson, builder: (column) => column);

  GeneratedColumn<double> get manualAdjustment => $composableBuilder(
      column: $table.manualAdjustment, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get finalCost =>
      $composableBuilder(column: $table.finalCost, builder: (column) => column);

  $$ProductTypesTableAnnotationComposer get productTypeId {
    final $$ProductTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableAnnotationComposer get sizeId {
    final $$SizesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableAnnotationComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableAnnotationComposer get threadTypeId {
    final $$ThreadTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TemplatesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TemplatesTable,
    Template,
    $$TemplatesTableFilterComposer,
    $$TemplatesTableOrderingComposer,
    $$TemplatesTableAnnotationComposer,
    $$TemplatesTableCreateCompanionBuilder,
    $$TemplatesTableUpdateCompanionBuilder,
    (Template, $$TemplatesTableReferences),
    Template,
    PrefetchHooks Function(
        {bool productTypeId, bool sizeId, bool threadTypeId})> {
  $$TemplatesTableTableManager(_$AppDatabase db, $TemplatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> productTypeId = const Value.absent(),
            Value<String> sizeId = const Value.absent(),
            Value<String> threadTypeId = const Value.absent(),
            Value<int> threadCount = const Value.absent(),
            Value<String> selectedAccessoryIdsJson = const Value.absent(),
            Value<String> selectedAdditionIdsJson = const Value.absent(),
            Value<double> manualAdjustment = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<double> finalCost = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TemplatesCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            productTypeId: productTypeId,
            sizeId: sizeId,
            threadTypeId: threadTypeId,
            threadCount: threadCount,
            selectedAccessoryIdsJson: selectedAccessoryIdsJson,
            selectedAdditionIdsJson: selectedAdditionIdsJson,
            manualAdjustment: manualAdjustment,
            notes: notes,
            finalCost: finalCost,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            required String productTypeId,
            required String sizeId,
            required String threadTypeId,
            Value<int> threadCount = const Value.absent(),
            Value<String> selectedAccessoryIdsJson = const Value.absent(),
            Value<String> selectedAdditionIdsJson = const Value.absent(),
            Value<double> manualAdjustment = const Value.absent(),
            Value<String> notes = const Value.absent(),
            required double finalCost,
            Value<int> rowid = const Value.absent(),
          }) =>
              TemplatesCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            productTypeId: productTypeId,
            sizeId: sizeId,
            threadTypeId: threadTypeId,
            threadCount: threadCount,
            selectedAccessoryIdsJson: selectedAccessoryIdsJson,
            selectedAdditionIdsJson: selectedAdditionIdsJson,
            manualAdjustment: manualAdjustment,
            notes: notes,
            finalCost: finalCost,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TemplatesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {productTypeId = false, sizeId = false, threadTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productTypeId,
                    referencedTable:
                        $$TemplatesTableReferences._productTypeIdTable(db),
                    referencedColumn:
                        $$TemplatesTableReferences._productTypeIdTable(db).id,
                  ) as T;
                }
                if (sizeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sizeId,
                    referencedTable:
                        $$TemplatesTableReferences._sizeIdTable(db),
                    referencedColumn:
                        $$TemplatesTableReferences._sizeIdTable(db).id,
                  ) as T;
                }
                if (threadTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.threadTypeId,
                    referencedTable:
                        $$TemplatesTableReferences._threadTypeIdTable(db),
                    referencedColumn:
                        $$TemplatesTableReferences._threadTypeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TemplatesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TemplatesTable,
    Template,
    $$TemplatesTableFilterComposer,
    $$TemplatesTableOrderingComposer,
    $$TemplatesTableAnnotationComposer,
    $$TemplatesTableCreateCompanionBuilder,
    $$TemplatesTableUpdateCompanionBuilder,
    (Template, $$TemplatesTableReferences),
    Template,
    PrefetchHooks Function(
        {bool productTypeId, bool sizeId, bool threadTypeId})>;
typedef $$OrdersTableCreateCompanionBuilder = OrdersCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String sourceType,
  required String description,
  Value<String> notes,
  Value<String?> productTypeId,
  Value<String?> sizeId,
  Value<String?> threadTypeId,
  Value<int?> threadCount,
  Value<String?> selectedAccessoryIdsJson,
  Value<String?> selectedAdditionIdsJson,
  Value<double?> manualAdjustment,
  Value<double?> baseCost,
  Value<double?> finalCost,
  Value<String> paymentStatus,
  Value<String> orderStatus,
  Value<int> rowid,
});
typedef $$OrdersTableUpdateCompanionBuilder = OrdersCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> sourceType,
  Value<String> description,
  Value<String> notes,
  Value<String?> productTypeId,
  Value<String?> sizeId,
  Value<String?> threadTypeId,
  Value<int?> threadCount,
  Value<String?> selectedAccessoryIdsJson,
  Value<String?> selectedAdditionIdsJson,
  Value<double?> manualAdjustment,
  Value<double?> baseCost,
  Value<double?> finalCost,
  Value<String> paymentStatus,
  Value<String> orderStatus,
  Value<int> rowid,
});

final class $$OrdersTableReferences
    extends BaseReferences<_$AppDatabase, $OrdersTable, Order> {
  $$OrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductTypesTable _productTypeIdTable(_$AppDatabase db) =>
      db.productTypes.createAlias(
          $_aliasNameGenerator(db.orders.productTypeId, db.productTypes.id));

  $$ProductTypesTableProcessedTableManager? get productTypeId {
    final $_column = $_itemColumn<String>('product_type_id');
    if ($_column == null) return null;
    final manager = $$ProductTypesTableTableManager($_db, $_db.productTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SizesTable _sizeIdTable(_$AppDatabase db) =>
      db.sizes.createAlias($_aliasNameGenerator(db.orders.sizeId, db.sizes.id));

  $$SizesTableProcessedTableManager? get sizeId {
    final $_column = $_itemColumn<String>('size_id');
    if ($_column == null) return null;
    final manager = $$SizesTableTableManager($_db, $_db.sizes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sizeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ThreadTypesTable _threadTypeIdTable(_$AppDatabase db) =>
      db.threadTypes.createAlias(
          $_aliasNameGenerator(db.orders.threadTypeId, db.threadTypes.id));

  $$ThreadTypesTableProcessedTableManager? get threadTypeId {
    final $_column = $_itemColumn<String>('thread_type_id');
    if ($_column == null) return null;
    final manager = $$ThreadTypesTableTableManager($_db, $_db.threadTypes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_threadTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$OrdersTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get threadCount => $composableBuilder(
      column: $table.threadCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAccessoryIdsJson => $composableBuilder(
      column: $table.selectedAccessoryIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedAdditionIdsJson => $composableBuilder(
      column: $table.selectedAdditionIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get manualAdjustment => $composableBuilder(
      column: $table.manualAdjustment,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get baseCost => $composableBuilder(
      column: $table.baseCost, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get finalCost => $composableBuilder(
      column: $table.finalCost, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get orderStatus => $composableBuilder(
      column: $table.orderStatus, builder: (column) => ColumnFilters(column));

  $$ProductTypesTableFilterComposer get productTypeId {
    final $$ProductTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableFilterComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableFilterComposer get sizeId {
    final $$SizesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableFilterComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableFilterComposer get threadTypeId {
    final $$ThreadTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableFilterComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get threadCount => $composableBuilder(
      column: $table.threadCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAccessoryIdsJson => $composableBuilder(
      column: $table.selectedAccessoryIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedAdditionIdsJson => $composableBuilder(
      column: $table.selectedAdditionIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get manualAdjustment => $composableBuilder(
      column: $table.manualAdjustment,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get baseCost => $composableBuilder(
      column: $table.baseCost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get finalCost => $composableBuilder(
      column: $table.finalCost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get orderStatus => $composableBuilder(
      column: $table.orderStatus, builder: (column) => ColumnOrderings(column));

  $$ProductTypesTableOrderingComposer get productTypeId {
    final $$ProductTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableOrderingComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableOrderingComposer get sizeId {
    final $$SizesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableOrderingComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableOrderingComposer get threadTypeId {
    final $$ThreadTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableOrderingComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get threadCount => $composableBuilder(
      column: $table.threadCount, builder: (column) => column);

  GeneratedColumn<String> get selectedAccessoryIdsJson => $composableBuilder(
      column: $table.selectedAccessoryIdsJson, builder: (column) => column);

  GeneratedColumn<String> get selectedAdditionIdsJson => $composableBuilder(
      column: $table.selectedAdditionIdsJson, builder: (column) => column);

  GeneratedColumn<double> get manualAdjustment => $composableBuilder(
      column: $table.manualAdjustment, builder: (column) => column);

  GeneratedColumn<double> get baseCost =>
      $composableBuilder(column: $table.baseCost, builder: (column) => column);

  GeneratedColumn<double> get finalCost =>
      $composableBuilder(column: $table.finalCost, builder: (column) => column);

  GeneratedColumn<String> get paymentStatus => $composableBuilder(
      column: $table.paymentStatus, builder: (column) => column);

  GeneratedColumn<String> get orderStatus => $composableBuilder(
      column: $table.orderStatus, builder: (column) => column);

  $$ProductTypesTableAnnotationComposer get productTypeId {
    final $$ProductTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.productTypeId,
        referencedTable: $db.productTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ProductTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.productTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SizesTableAnnotationComposer get sizeId {
    final $$SizesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sizeId,
        referencedTable: $db.sizes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SizesTableAnnotationComposer(
              $db: $db,
              $table: $db.sizes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ThreadTypesTableAnnotationComposer get threadTypeId {
    final $$ThreadTypesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.threadTypeId,
        referencedTable: $db.threadTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ThreadTypesTableAnnotationComposer(
              $db: $db,
              $table: $db.threadTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$OrdersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OrdersTable,
    Order,
    $$OrdersTableFilterComposer,
    $$OrdersTableOrderingComposer,
    $$OrdersTableAnnotationComposer,
    $$OrdersTableCreateCompanionBuilder,
    $$OrdersTableUpdateCompanionBuilder,
    (Order, $$OrdersTableReferences),
    Order,
    PrefetchHooks Function(
        {bool productTypeId, bool sizeId, bool threadTypeId})> {
  $$OrdersTableTableManager(_$AppDatabase db, $OrdersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> sourceType = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<String?> productTypeId = const Value.absent(),
            Value<String?> sizeId = const Value.absent(),
            Value<String?> threadTypeId = const Value.absent(),
            Value<int?> threadCount = const Value.absent(),
            Value<String?> selectedAccessoryIdsJson = const Value.absent(),
            Value<String?> selectedAdditionIdsJson = const Value.absent(),
            Value<double?> manualAdjustment = const Value.absent(),
            Value<double?> baseCost = const Value.absent(),
            Value<double?> finalCost = const Value.absent(),
            Value<String> paymentStatus = const Value.absent(),
            Value<String> orderStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OrdersCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            sourceType: sourceType,
            description: description,
            notes: notes,
            productTypeId: productTypeId,
            sizeId: sizeId,
            threadTypeId: threadTypeId,
            threadCount: threadCount,
            selectedAccessoryIdsJson: selectedAccessoryIdsJson,
            selectedAdditionIdsJson: selectedAdditionIdsJson,
            manualAdjustment: manualAdjustment,
            baseCost: baseCost,
            finalCost: finalCost,
            paymentStatus: paymentStatus,
            orderStatus: orderStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String sourceType,
            required String description,
            Value<String> notes = const Value.absent(),
            Value<String?> productTypeId = const Value.absent(),
            Value<String?> sizeId = const Value.absent(),
            Value<String?> threadTypeId = const Value.absent(),
            Value<int?> threadCount = const Value.absent(),
            Value<String?> selectedAccessoryIdsJson = const Value.absent(),
            Value<String?> selectedAdditionIdsJson = const Value.absent(),
            Value<double?> manualAdjustment = const Value.absent(),
            Value<double?> baseCost = const Value.absent(),
            Value<double?> finalCost = const Value.absent(),
            Value<String> paymentStatus = const Value.absent(),
            Value<String> orderStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OrdersCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            sourceType: sourceType,
            description: description,
            notes: notes,
            productTypeId: productTypeId,
            sizeId: sizeId,
            threadTypeId: threadTypeId,
            threadCount: threadCount,
            selectedAccessoryIdsJson: selectedAccessoryIdsJson,
            selectedAdditionIdsJson: selectedAdditionIdsJson,
            manualAdjustment: manualAdjustment,
            baseCost: baseCost,
            finalCost: finalCost,
            paymentStatus: paymentStatus,
            orderStatus: orderStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$OrdersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {productTypeId = false, sizeId = false, threadTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (productTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.productTypeId,
                    referencedTable:
                        $$OrdersTableReferences._productTypeIdTable(db),
                    referencedColumn:
                        $$OrdersTableReferences._productTypeIdTable(db).id,
                  ) as T;
                }
                if (sizeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sizeId,
                    referencedTable: $$OrdersTableReferences._sizeIdTable(db),
                    referencedColumn:
                        $$OrdersTableReferences._sizeIdTable(db).id,
                  ) as T;
                }
                if (threadTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.threadTypeId,
                    referencedTable:
                        $$OrdersTableReferences._threadTypeIdTable(db),
                    referencedColumn:
                        $$OrdersTableReferences._threadTypeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$OrdersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OrdersTable,
    Order,
    $$OrdersTableFilterComposer,
    $$OrdersTableOrderingComposer,
    $$OrdersTableAnnotationComposer,
    $$OrdersTableCreateCompanionBuilder,
    $$OrdersTableUpdateCompanionBuilder,
    (Order, $$OrdersTableReferences),
    Order,
    PrefetchHooks Function(
        {bool productTypeId, bool sizeId, bool threadTypeId})>;
typedef $$MaterialsTableCreateCompanionBuilder = MaterialsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  required String name,
  required String type,
  Value<String?> color,
  required String unit,
  Value<double> stock,
  Value<double> minStock,
  Value<int> rowid,
});
typedef $$MaterialsTableUpdateCompanionBuilder = MaterialsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> createdBy,
  Value<String?> updatedBy,
  Value<String> syncStatus,
  Value<String> name,
  Value<String> type,
  Value<String?> color,
  Value<String> unit,
  Value<double> stock,
  Value<double> minStock,
  Value<int> rowid,
});

class $$MaterialsTableFilterComposer
    extends Composer<_$AppDatabase, $MaterialsTable> {
  $$MaterialsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stock => $composableBuilder(
      column: $table.stock, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get minStock => $composableBuilder(
      column: $table.minStock, builder: (column) => ColumnFilters(column));
}

class $$MaterialsTableOrderingComposer
    extends Composer<_$AppDatabase, $MaterialsTable> {
  $$MaterialsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedBy => $composableBuilder(
      column: $table.updatedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stock => $composableBuilder(
      column: $table.stock, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get minStock => $composableBuilder(
      column: $table.minStock, builder: (column) => ColumnOrderings(column));
}

class $$MaterialsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaterialsTable> {
  $$MaterialsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get stock =>
      $composableBuilder(column: $table.stock, builder: (column) => column);

  GeneratedColumn<double> get minStock =>
      $composableBuilder(column: $table.minStock, builder: (column) => column);
}

class $$MaterialsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MaterialsTable,
    Material,
    $$MaterialsTableFilterComposer,
    $$MaterialsTableOrderingComposer,
    $$MaterialsTableAnnotationComposer,
    $$MaterialsTableCreateCompanionBuilder,
    $$MaterialsTableUpdateCompanionBuilder,
    (Material, BaseReferences<_$AppDatabase, $MaterialsTable, Material>),
    Material,
    PrefetchHooks Function()> {
  $$MaterialsTableTableManager(_$AppDatabase db, $MaterialsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaterialsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaterialsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaterialsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<double> stock = const Value.absent(),
            Value<double> minStock = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MaterialsCompanion(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            type: type,
            color: color,
            unit: unit,
            stock: stock,
            minStock: minStock,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<String?> updatedBy = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            required String name,
            required String type,
            Value<String?> color = const Value.absent(),
            required String unit,
            Value<double> stock = const Value.absent(),
            Value<double> minStock = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MaterialsCompanion.insert(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            createdBy: createdBy,
            updatedBy: updatedBy,
            syncStatus: syncStatus,
            name: name,
            type: type,
            color: color,
            unit: unit,
            stock: stock,
            minStock: minStock,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MaterialsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MaterialsTable,
    Material,
    $$MaterialsTableFilterComposer,
    $$MaterialsTableOrderingComposer,
    $$MaterialsTableAnnotationComposer,
    $$MaterialsTableCreateCompanionBuilder,
    $$MaterialsTableUpdateCompanionBuilder,
    (Material, BaseReferences<_$AppDatabase, $MaterialsTable, Material>),
    Material,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductTypesTableTableManager get productTypes =>
      $$ProductTypesTableTableManager(_db, _db.productTypes);
  $$SizesTableTableManager get sizes =>
      $$SizesTableTableManager(_db, _db.sizes);
  $$ThreadTypesTableTableManager get threadTypes =>
      $$ThreadTypesTableTableManager(_db, _db.threadTypes);
  $$BasePricesTableTableManager get basePrices =>
      $$BasePricesTableTableManager(_db, _db.basePrices);
  $$AccessoriesTableTableManager get accessories =>
      $$AccessoriesTableTableManager(_db, _db.accessories);
  $$AdditionsTableTableManager get additions =>
      $$AdditionsTableTableManager(_db, _db.additions);
  $$TemplatesTableTableManager get templates =>
      $$TemplatesTableTableManager(_db, _db.templates);
  $$OrdersTableTableManager get orders =>
      $$OrdersTableTableManager(_db, _db.orders);
  $$MaterialsTableTableManager get materials =>
      $$MaterialsTableTableManager(_db, _db.materials);
}
