// core/base/service/base_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rafproje/core/model/base_firebase_model.dart';

abstract class BaseService<T extends BaseFirestoreModel> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  String get collectionPath;
  
  // BURASI DEĞİŞTİ: Artık docId de alıyor
  T fromMap(Map<String, dynamic> data, String docId); 

  CollectionReference<Map<String, dynamic>> get _collection => firestore.collection(collectionPath);

  Future<T?> getById(String id) async {
    var doc = await _collection.doc(id).get();
    // doc.id'yi fromMap'e gönderiyoruz
    return (doc.exists && doc.data() != null) ? fromMap(doc.data()!, doc.id) : null;
  }

  Future<List<T>> getAll() async {
    var snapshot = await _collection.get();
    // doc.id'yi her döküman için modele paslıyoruz
    return snapshot.docs.map((doc) => fromMap(doc.data(), doc.id)).toList();
  }


  // --- CRUD METOTLARI ---
  Future<void> createOrUpdate(T model) async {
    await _collection.doc(model.uid).set(model.toMap());
  }

  Future<void> delete(String id) async {
    await _collection.doc(id).delete();
  }
}