import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';

import 'package:rafproje/viewmodel/auth/splash/auth_view_model.dart';

class SplashViewModel extends ChangeNotifier {
  Future<void> initSplash(BuildContext context) async {
    final authProvider = Provider.of<AuthViewModel>(context, listen: false);
    
    // 1. Önce cache'deki kullanıcıyı yükle
    await authProvider.checkUserStatus();
    
    // 2. Kısa bir bekleme (Animasyon veya Logo görünmesi için)
    await Future.delayed(const Duration(seconds: 4));

    // 3. Yönlendirme yap
    if (authProvider.isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
}