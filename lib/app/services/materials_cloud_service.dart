import 'package:cloud_firestore/cloud_firestore.dart';

class CloudMaterialRecord {
  const CloudMaterialRecord({
    required this.id,
    required this.name,
    required this.type,
    required this.color,
    required this.unit,
    required this.stock,
    required this.minStock,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
  });

  final String id;
  final String name;
  final String type;
  final String? color;
  final String unit;
  final double stock;
  final double minStock;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;

  factory CloudMaterialRecord.fromMap(Map<String, dynamic> map) {
    DateTime parseDate(dynamic value) {
      if (value is int) {
        return DateTime.fromMillisecondsSinceEpoch(value);
      }
      if (value is Timestamp) {
        return value.toDate();
      }
      if (value is String) {
        return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
      }
      return DateTime.fromMillisecondsSinceEpoch(0);
    }

    double parseDouble(dynamic value) {
      if (value is num) return value.toDouble();
      return double.tryParse(value.toString()) ?? 0;
    }

    return CloudMaterialRecord(
      id: map['id'] as String,
      name: (map['name'] ?? '') as String,
      type: (map['type'] ?? '') as String,
      color: map['color'] as String?,
      unit: (map['unit'] ?? '') as String,
      stock: parseDouble(map['stock']),
      minStock: parseDouble(map['minStock']),
      createdAt: parseDate(map['createdAt']),
      updatedAt: parseDate(map['updatedAt']),
      createdBy: map['createdBy'] as String?,
      updatedBy: map['updatedBy'] as String?,
    );
  }
}

class MaterialsCloudService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _materialsCollection {
    return _firestore
        .collection('workspace')
        .doc('default')
        .collection('materials');
  }

  Future<void> upsertMaterial({
    required String id,
    required String name,
    required String type,
    required String? color,
    required String unit,
    required double stock,
    required double minStock,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String? createdBy,
    required String? updatedBy,
  }) async {
    await _materialsCollection.doc(id).set({
      'id': id,
      'name': name,
      'type': type,
      'color': color,
      'unit': unit,
      'stock': stock,
      'minStock': minStock,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
      'createdBy': createdBy,
      'updatedBy': updatedBy,
    }, SetOptions(merge: true));
  }

  Future<List<CloudMaterialRecord>> fetchAllMaterials() async {
    final snapshot = await _materialsCollection.get();
    return snapshot.docs
        .map((doc) => CloudMaterialRecord.fromMap(doc.data()))
        .toList();
  }

  Future<void> deleteMaterial(String id) async {
    await _materialsCollection.doc(id).delete();
  }
}