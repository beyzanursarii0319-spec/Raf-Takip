import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/model/base_firebase_model.dart';

class ShelfLogModel implements BaseFirestoreModel {
  @override
  final String uid; // Firestore Document ID
  final String shelfId;
  final String shelfName;
  final String staffName;
  final DateTime timestamp;
  final String eventType; // 'critical', 'refilled', 'updated', 'deleted'
  final String? description;
  final int? statusAtTime;

  ShelfLogModel({
    required this.uid, // Artık opsiyonel değil, servis katmanında üretilecek
    required this.shelfId,
    required this.shelfName,
    required this.staffName,
    required this.timestamp,
    required this.eventType,
    this.description,
    this.statusAtTime,
  });

  // --- UI YARDIMCILARI ---

  Color get eventColor {
    switch (eventType) {
      case 'critical': return Colors.redAccent;
      case 'refilled': return Colors.green;
      case 'updated': return Colors.orange;
      case 'deleted': return Colors.black54;
      default: return Colors.blueGrey;
    }
  }

  IconData get eventIcon {
    switch (eventType) {
      case 'critical': return Icons.warning_amber_rounded;
      case 'refilled': return Icons.local_shipping_rounded;
      case 'updated': return Icons.edit_note_rounded;
      case 'deleted': return Icons.delete_forever_rounded;
      default: return Icons.info_outline;
    }
  }

  String get formattedDate {
    final now = DateTime.now();
    final format = (now.day == timestamp.day && now.month == timestamp.month && now.year == timestamp.year)
        ? DateFormat('HH:mm')
        : DateFormat('dd MMM HH:mm');
    return format.format(timestamp);
  }

  // --- FIREBASE SERİALİZATİON ---

  factory ShelfLogModel.fromMap(Map<String, dynamic> data, String documentId) {
    return ShelfLogModel(
      uid: documentId,
      shelfId: data['shelfId'] ?? '',
      shelfName: data['shelfName'] ?? 'Bilinmeyen Raf',
      staffName: data['staffName'] ?? 'Sistem',
      // Firebase'den gelen Timestamp'i DateTime'a çeviriyoruz
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      eventType: data['eventType'] ?? 'unknown',
      description: data['description'],
      statusAtTime: data['statusAtTime'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'shelfId': shelfId,
      'shelfName': shelfName,
      'staffName': staffName,
      // Kaydederken cihaz saatini değil, sunucu saatini kullanmak en sağlıklısıdır
      'timestamp': FieldValue.serverTimestamp(), 
      'eventType': eventType,
      'description': description,
      'statusAtTime': statusAtTime,
    };
  }
}