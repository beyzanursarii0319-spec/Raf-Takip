import 'package:flutter/material.dart';
import '../../../core/constant/management/cache_manager.dart';
import '../../../model/user_model.dart';


class AuthViewModel extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  final CacheManager _cache = CacheManager();

  // Uygulama başlarken Cache'den kullanıcıyı çeker (Splash'ta çağrılacak)
  Future<void> checkUserStatus() async {
    _user = await _cache.getUser();
    notifyListeners();
  }

  Future<void> login(UserModel newUser) async {
    _user = newUser;
    await _cache.saveUser(newUser); // Cache'e yaz
    notifyListeners();
  }

  // Çıkış yapınca çağrılır
  Future<void> logout() async {
    _user = null;
    await _cache.removeUser(); // Cache'ten sil
    notifyListeners();
  }
}