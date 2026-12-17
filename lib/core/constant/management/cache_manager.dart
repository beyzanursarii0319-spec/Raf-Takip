import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/user_model.dart';

class CacheManager {
  static const String _userKey = "active_user";

  // Kullanıcıyı Kaydet
  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toMap()));
  }

  // Kullanıcıyı Oku
  Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userStr = prefs.getString(_userKey);
    
    if (userStr != null) {
      final Map<String, dynamic> userMap = jsonDecode(userStr);
      
      // Düzeltme Burası:
      // Map içindeki 'id' değerini alıyoruz ve fromMap'e docId olarak gönderiyoruz.
      // Böylece UserModel içindeki uid alanı boş kalmaz.
      return UserModel.fromMap(userMap, userMap['uid'] ?? ""); 
    }
    return null;
  }

  // Kullanıcıyı Sil (Logout için)
  Future<void> removeUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}