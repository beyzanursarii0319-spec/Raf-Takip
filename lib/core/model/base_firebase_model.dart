abstract class BaseFirestoreModel {
  String get uid; // Her dokümanın bir ID'si olmalı
  Map<String, dynamic> toMap();
}