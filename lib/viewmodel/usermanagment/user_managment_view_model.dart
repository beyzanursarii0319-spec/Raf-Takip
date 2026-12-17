// viewmodel/usermanagment/user_managment_view_model.dart
import 'package:flutter/material.dart';
import 'package:rafproje/core/service/auth_service.dart';
import 'package:rafproje/core/service/user_service.dart';
import 'package:rafproje/model/user_model.dart';
import '../../core/constant/enum/user_role_enum.dart';

class UserManagementViewModel extends ChangeNotifier {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  
  List<UserModel> _allUsers = [];
  List<UserModel> get allUsers => _allUsers;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchUsers() async {
    _setLoading(true);
    _allUsers = await _userService.getAll();
    _setLoading(false);
  }

  // TAM DİNAMİK EKLEME AKIŞI
  Future<void> createStaff({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    _setLoading(true);
    try {
      // 1. Önce Firebase Auth'a kaydet
      String? uid = await _authService.signUpStaff(email, password);

      if (uid != null) {
        // 2. Auth'tan gelen UID ile Firestore'a kaydet
        final newUser = UserModel(
          uid: uid,
          name: name,
          email: email,
          role: role, 
          isActive: true,
        );
        await _userService.createOrUpdate(newUser);
        await fetchUsers(); // Listeyi yenile
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteUser(String uid) async {
    _setLoading(true);
    try {
      await _userService.delete(uid); // Firestore'dan siler
      _allUsers.removeWhere((u) => u.uid == uid );
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool val) { _isLoading = val; notifyListeners(); }
}