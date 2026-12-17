import 'package:flutter/material.dart';
import '../../model/shelf_model.dart';
import '../home/home_view_model.dart';

class ShelfDetailViewModel extends ChangeNotifier {
  final HomeViewModel homeVM; 
  ShelfDetailViewModel(this.homeVM);

  // ARTIK BURADA OLUŞTURUYORUZ
  Future<void> deleteShelf(String id) async {
    // 1. Firebase'den sil (Gelecek planı)
    // 2. Ana listeden silmesi için HomeVM'e haber ver
    homeVM.removeSingleShelf(id);
  }

  Future<void> updateShelf(ShelfModel newShelf) async {
    // 1. Firebase'i güncelle
    // 2. Ana listeyi güncellemesi için HomeVM'e pasla
    homeVM.updateSingleShelf(newShelf);
  }
}