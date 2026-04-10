import 'package:cloud_firestore/cloud_firestore.dart';

class CloudOrderRecord {
  const CloudOrderRecord({
    required this.id,
    required this.sourceType,
    required this.description,
    required this.notes,
    required this.productTypeId,
    required this.sizeId,
    required this.threadTypeId,
    required this.threadCount,
    required this.selectedAccessoryIdsJson,
    required this.selectedAdditionIdsJson,
    required this.manualAdjustment,
    required this.baseCost,
    required this.finalCost,
    required this.paymentStatus,
    required this.orderStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
  });

  final String id;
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
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? createdBy;
  final String? updatedBy;

  factory CloudOrderRecord.fromMap(Map<String, dynamic> map) {
    DateTime parseDate(dynamic value) {
      if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
      if (value is Timestamp) return value.toDate();
      if (value is String) {
        return DateTime.tryParse(value) ??
            DateTime.fromMillisecondsSinceEpoch(0);
      }
      return DateTime.fromMillisecondsSinceEpoch(0);
    }

    double? parseNullableDouble(dynamic value) {
      if (value == null) return null;
      if (value is num) return value.toDouble();
      return double.tryParse(value.toString());
    }

    int? parseNullableInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      return int.tryParse(value.toString());
    }

    return CloudOrderRecord(
      id: map['id'] as String,
      sourceType: (map['sourceType'] ?? '') as String,
      description: (map['description'] ?? '') as String,
      notes: (map['notes'] ?? '') as String,
      productTypeId: map['productTypeId'] as String?,
      sizeId: map['sizeId'] as String?,
      threadTypeId: map['threadTypeId'] as String?,
      threadCount: parseNullableInt(map['threadCount']),
      selectedAccessoryIdsJson: map['selectedAccessoryIdsJson'] as String?,
      selectedAdditionIdsJson: map['selectedAdditionIdsJson'] as String?,
      manualAdjustment: parseNullableDouble(map['manualAdjustment']),
      baseCost: parseNullableDouble(map['baseCost']),
      finalCost: parseNullableDouble(map['finalCost']),
      paymentStatus: (map['paymentStatus'] ?? 'not_paid') as String,
      orderStatus: (map['orderStatus'] ?? 'new') as String,
      createdAt: parseDate(map['createdAt']),
      updatedAt: parseDate(map['updatedAt']),
      createdBy: map['createdBy'] as String?,
      updatedBy: map['updatedBy'] as String?,
    );
  }
}

class OrdersCloudService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _ordersCollection {
    return _firestore
        .collection('workspace')
        .doc('default')
        .collection('orders');
  }

  Future<void> upsertOrder({
    required String id,
    required String sourceType,
    required String description,
    required String notes,
    required String? productTypeId,
    required String? sizeId,
    required String? threadTypeId,
    required int? threadCount,
    required String? selectedAccessoryIdsJson,
    required String? selectedAdditionIdsJson,
    required double? manualAdjustment,
    required double? baseCost,
    required double? finalCost,
    required String paymentStatus,
    required String orderStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String? createdBy,
    required String? updatedBy,
  }) async {
    await _ordersCollection.doc(id).set({
      'id': id,
      'sourceType': sourceType,
      'description': description,
      'notes': notes,
      'productTypeId': productTypeId,
      'sizeId': sizeId,
      'threadTypeId': threadTypeId,
      'threadCount': threadCount,
      'selectedAccessoryIdsJson': selectedAccessoryIdsJson,
      'selectedAdditionIdsJson': selectedAdditionIdsJson,
      'manualAdjustment': manualAdjustment,
      'baseCost': baseCost,
      'finalCost': finalCost,
      'paymentStatus': paymentStatus,
      'orderStatus': orderStatus,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
      'createdBy': createdBy,
      'updatedBy': updatedBy,
    }, SetOptions(merge: true));
  }

  Future<List<CloudOrderRecord>> fetchAllOrders() async {
    final snapshot = await _ordersCollection.get();
    return snapshot.docs
        .map((doc) => CloudOrderRecord.fromMap(doc.data()))
        .toList();
  }

  Future<void> deleteOrder(String id) async {
    await _ordersCollection.doc(id).delete();
  }
}