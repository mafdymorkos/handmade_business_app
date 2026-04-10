import 'package:cloud_firestore/cloud_firestore.dart';

class PricingTemplatesCloudService {
  final _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _setup =>
      _firestore.collection('workspace').doc('default').collection('pricing_setup');

  CollectionReference<Map<String, dynamic>> get _templates =>
      _firestore.collection('workspace').doc('default').collection('templates');

  // ================== SETUP ==================
  Future<void> upsertSetup({
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await _setup.doc(id).set(data, SetOptions(merge: true));
  }

  Future<List<Map<String, dynamic>>> fetchAllSetup() async {
    final res = await _setup.get();
    return res.docs.map((e) => e.data()).toList();
  }

  // ================== TEMPLATES ==================
  Future<void> upsertTemplate({
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await _templates.doc(id).set(data, SetOptions(merge: true));
  }

  Future<List<Map<String, dynamic>>> fetchAllTemplates() async {
    final res = await _templates.get();
    return res.docs.map((e) => e.data()).toList();
  }
}