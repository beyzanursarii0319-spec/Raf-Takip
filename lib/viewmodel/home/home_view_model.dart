import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import '../../model/shelf_model.dart';

class HomeViewModel extends ChangeNotifier {
  int _currentTabIndex = 0;
  int get currentTabIndex => _currentTabIndex;

final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  // --- Raf Verileri (Mock Data) ---
  final List<ShelfModel> _shelves= [];

  List<ShelfModel> get shelves => _shelves;

  // --- Mantıksal Fonksiyonlar ---

  ShelfModel? get mostCriticalShelf {
    if (_shelves.isEmpty) return null;
    var sorted = List<ShelfModel>.from(_shelves)
      ..sort((a, b) => a.status.compareTo(b.status));

    return sorted.first.isCritical ? sorted.first : null;
  }

  // Raf Güncelleme (Dolum veya Admin Düzenleme)
  void updateSingleShelf(ShelfModel updatedShelf) {
    int index = _shelves.indexWhere((s) => s.uid == updatedShelf.uid);
    if (index != -1) {
      _shelves[index] = updatedShelf;
      notifyListeners();
    }
  }

  // Raf Silme (Admin)
   void removeSingleShelf(String id) async {
    await _firestore.collection('shelves').doc(id).delete();
    _shelves.removeWhere((s) => s.uid == id);
    notifyListeners();
  }

  // Yeni Raf Ekleme (Admin)
  void addNewShelf(ShelfModel newShelf) {
    _shelves.add(newShelf);
    notifyListeners();
  }
  
  void markAsRefilled(String shelfId) {

  int index = _shelves.indexWhere((element) => element.uid == shelfId);
  if (index != -1) {

    // Nesnenin içindeki değeri değiştirmek yerine,

    // status'u 100 olan yeni bir kopyasını oluşturup listeye koyuyoruz.

    _shelves[index] = _shelves[index].copyWith(

      status: 100,

      processStatus: 'completed' // Dolum bittiği için durumu da güncelleyelim

    );
    notifyListeners();
  }
  }

  // --- RESİM YÜKLEME VE KAYDETME ---

  Future<void> addNewShelfWithImage({
    required String name,
    required String type,
    required String location,
    required String staffId,
    File? imageFile,
  }) async {
    try {
      // 1. Benzersiz bir ID oluştur (Firestore'dan alabiliriz)
      String shelfId = _firestore.collection('shelves').doc().id;
      String imageUrl = ""; // Varsayılan boş veya bir placeholder olabilir

      // 2. Eğer resim varsa Firebase Storage'a yükle
      if (imageFile != null) {
        Reference ref = _storage.ref().child('shelves').child('$shelfId.jpg');
        await ref.putFile(imageFile);
        imageUrl = await ref.getDownloadURL();
      }

      // 3. Modeli oluştur
      final newShelf = ShelfModel(
        uid: shelfId,
        name: name,
        type: type,
        status: 100,
        location: location,
        staffId: staffId,
        imageUrl: imageUrl,
        processStatus: 'waiting',
      );

      // 4. Firestore'a kaydet
      await _firestore.collection('shelves').doc(shelfId).set(newShelf.toMap());

      // 5. Lokal listeye ekle ve haber ver
      _shelves.add(newShelf);
      notifyListeners();
    } catch (e) {
      debugPrint("Ekleme Hatası: $e");
    }
  }

  // --- DİĞER METOTLAR ---

  Future<void> fetchShelves() async {
    var snapshot = await _firestore.collection('shelves').get();
    _shelves.clear(); // Listeyi temizle
    _shelves.addAll(
      snapshot.docs.map((doc) => ShelfModel.fromMap(doc.data(), doc.id)).toList()
    );
    notifyListeners();
  }


}