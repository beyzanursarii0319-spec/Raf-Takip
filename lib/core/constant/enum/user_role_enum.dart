enum UserRole {
  admin,
  manager,
  assistant;

  // Firestore'dan gelen String'i Enum'a çevirmek için yardımcı fonksiyon
  static UserRole fromString(String? role) {
    switch (role?.toLowerCase()) {
      case 'admin':
        return UserRole.admin; // "admin" ifadesi de manager olarak kabul edilsin
      case 'manager':
        return UserRole.manager;
      case 'assistant':
        return UserRole.assistant;
      default:
        return UserRole.assistant; // Varsayılan değer
    }
  }

  // Enum'ı Firestore'a String olarak kaydetmek için
  String get nameValue => name; 
}