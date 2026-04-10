import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get uid {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('No authenticated Firebase user found.');
    }
    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> get materialsCollection {
    return _db.collection('users').doc(uid).collection('materials');
  }

}