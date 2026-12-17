import 'package:flutter/material.dart';
import '../../model/shelf_log_model.dart';

class ReportViewModel extends ChangeNotifier {
  List<ShelfLogModel> _logs = [];
  bool _isLoading = false;

  List<ShelfLogModel> get logs => _logs;
  bool get isLoading => _isLoading;

  // --- MOCK VERİ ÇEKME (Firebase yerine) ---
  Future<void> fetchLogs() async {
    _setLoading(true);
    
    // İnternet hızını simüle etmek için 1.5 saniye bekleme ekliyoruz
    await Future.delayed(const Duration(milliseconds: 1500));

    // Senin ShelfLogModel yapına uygun sahte veriler
    _logs = [
      ShelfLogModel(
        uid: "log1",
        shelfId: "A-101",
        shelfName: "Domates Konservesi",
        staffName: "Mehmet Yılmaz",
        timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
        eventType: 'refilled',
        description: "Raf tamamen dolduruldu, son kullanma tarihleri kontrol edildi.",
        statusAtTime: 100,
      ),
      ShelfLogModel(
        uid: "log2",
        shelfId: "D-303",
        shelfName: "Sıvı Deterjanlar",
        staffName: "Sistem",
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        eventType: 'critical',
        description: "Stok kritik seviyenin (%8) altına düştü!",
        statusAtTime: 8,
      ),
      ShelfLogModel(
        uid: "log3",
        shelfId: "U-202",
        shelfName: "Efsane Un",
        staffName: "Ali Veli",
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        eventType: 'updated',
        description: "Raf konumu B3'ten B4'e güncellendi.",
        statusAtTime: 65,
      ),
      ShelfLogModel(
        uid: "log4",
        shelfId: "A-101",
        shelfName: "Domates Konservesi",
        staffName: "Sistem",
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        eventType: 'critical',
        description: "Stok kritik seviyenin (%12) altına düştü!",
        statusAtTime: 12,
      ),
    ];

    _setLoading(false);
  }

  // --- HESAPLANMIŞ ÖZELLİKLER ---
  int get totalRefills => _logs.where((l) => l.eventType == 'refilled').length;
  int get totalCriticals => _logs.where((l) => l.eventType == 'critical').length;
  
  double get efficiencyScore {
    if (_logs.isEmpty) return 0.0;
    // Basit bir verimlilik mantığı: (Dolum / Toplam İşlem) * 100
    return (totalRefills / _logs.length) * 100;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}