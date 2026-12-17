import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../model/user_model.dart';
import '../splash/auth_view_model.dart';
import '../../../core/service/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  String? _emailError;
  String? get emailError => _emailError;

  String? _passwordError;
  String? get passwordError => _passwordError;

  String? _generalError;
  String? get generalError => _generalError;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    _emailError = null;
    _passwordError = null;
    _generalError = null;
    notifyListeners();

    final String email = emailController.text.trim();
    final String password = passwordController.text; // Şifrede trim yapmıyoruz

    if (email.isEmpty) {
      _emailError = "E-posta alanı boş olamaz";
    }
    if (password.isEmpty) {
      _passwordError = "Şifre alanı boş olamaz";
    }

    if (_emailError != null || _passwordError != null) {
      notifyListeners();
      return;
    }

    _setLoading(true);

    try {
      UserModel? user = await _authService.signIn(email, password);
      
      if (user != null && context.mounted) {
        // Global Auth state'i güncelle
        Provider.of<AuthViewModel>(context, listen: false).login(user);
        Navigator.pushReplacementNamed(context, '/home');
      }
    } on FirebaseAuthException catch (e) {
      // 400 Bad Request hatalarının Türkçeleştirilmesi
      switch (e.code) {
        case 'user-not-found':
          _emailError = "Bu e-posta ile kayıtlı bir kullanıcı yok.";
          break;
        case 'wrong-password':
          _passwordError = "Girdiğiniz şifre hatalı.";
          break;
        case 'invalid-email':
          _emailError = "Geçersiz bir e-posta formatı girdiniz.";
          break;
        case 'user-disabled':
          _generalError = "Bu kullanıcı hesabı askıya alınmış.";
          break;
        case 'invalid-credential':
          _generalError = "E-posta veya şifre hatalı.";
          break;
        default:
          _generalError = "Giriş yapılamadı: ${e.message}";
      }
    } catch (e) {
      _generalError = "Beklenmedik bir hata oluştu: $e";
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}