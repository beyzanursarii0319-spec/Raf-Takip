import 'package:flutter/material.dart';

import '../core/model/base_firebase_model.dart';

class ShelfModel implements BaseFirestoreModel {
  @override
  final String uid; // Firebase UID
  final String type;
  final String name;
  final int status;
  final String location;
  final String staffId;
  final String imageUrl; // ARTIK BURASI URL TUTACAK
  final String? note;
  final String processStatus;

  ShelfModel({
    required this.uid,
    required this.type,
    required this.name,
    required this.status,
    required this.location,
    required this.staffId,
    required this.imageUrl, // Zorunlu hale getirdik
    this.note,
    required this.processStatus,
  });
// --- HESAPLANMIŞ ÖZELLİK (GETTER) ---
  // Firebase'den çekilmez, mevcut 'status' değerine göre anlık sonuç üretir.
  bool get isCritical => status < 20;

  // Hatta renkleri bile burada tanımlayabilirsin:
  Color get statusColor => isCritical ? Colors.redAccent : Colors.green;
  // --- Firebase'den Veri Okuma ---
  factory ShelfModel.fromMap(Map<String, dynamic> data, String documentId) {
    return ShelfModel(
      uid: documentId,
      type: data['type'] ?? '',
      name: data['name'] ?? '',
      status: data['status'] ?? 0,
      location: data['location'] ?? '',
      staffId: data['staffId'] ?? '',
      // Firebase'de resim yoksa varsayılan bir placeholder linki koyabilirsin
      imageUrl: data['imageUrl'] ?? 'https://firebasestorage.googleapis.com/.../default_shelf.png',
      note: data['note'],
      processStatus: data['processStatus'] ?? 'waiting',
    );
  }

  // --- Firebase'e Veri Gönderme ---
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'name': name,
      'status': status,
      'location': location,
      'staffId': staffId,
      'imageUrl': imageUrl,
      'note': note,
      'processStatus': processStatus,
    };
  }

  // --- Veri Güncelleme (copyWith) ---
  ShelfModel copyWith({
    String? id,
    String? type,
    String? name,
    int? status,
    String? location,
    String? staffId,
    String? imageUrl,
    String? note,
    String? processStatus,
  }) {
    return ShelfModel(
      uid: id ?? this.uid,
      type: type ?? this.type,
      name: name ?? this.name,
      status: status ?? this.status,
      location: location ?? this.location,
      staffId: staffId ?? this.staffId,
      imageUrl: imageUrl ?? this.imageUrl,
      note: note ?? this.note,
      processStatus: processStatus ?? this.processStatus,
    );
  }
}