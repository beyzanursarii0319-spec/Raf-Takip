// core/service/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:rafproje/core/service/user_service.dart';
import 'package:rafproje/model/user_model.dart';
import '../constant/management/firebase_options.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserService _userService = UserService();

  // --- 1. GİRİŞ YAPMA METODU (Personel İçin) ---
  Future<UserModel?> signIn(String email, String password) async {
    try {
      // Firebase Auth ile giriş yap
      UserCredential res = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (res.user != null) {
        // Giriş başarılıysa Firestore'dan kullanıcı verilerini (isim, rol vb.) çek
        return await _userService.getById(res.user!.uid);
      }
    } on FirebaseAuthException {
      // Hatayı ViewModel'deki switch-case yakalasın diye dışarı fırlatıyoruz
      rethrow;
    } catch (e) {
      throw Exception("Giriş işlemi sırasında teknik bir hata oluştu: $e");
    }
    return null;
  }

  // --- 2. YENİ PERSONEL OLUŞTURMA (Admin İçin) ---
  Future<String?> signUpStaff(String email, String password) async {
    // Admin'in kendi oturumunun kapanmaması için ikincil bir instance kullanıyoruz
    // Bu sayede Admin sisteme yeni birini eklerken kendi hesabı "çıkış yapmış" olmaz.
    FirebaseApp tempApp = await Firebase.initializeApp(
      name: 'TemporaryApp',
      options: DefaultFirebaseOptions.currentPlatform,
    );

    try {
      UserCredential res = await FirebaseAuth.instanceFor(app: tempApp)
          .createUserWithEmailAndPassword(email: email, password: password);
      
      String? uid = res.user?.uid;
      
      // İşi bitince geçici uygulamayı kapat
      await tempApp.delete(); 
      
      return uid; // Başarılıysa UID döner
    } on FirebaseAuthException {
      await tempApp.delete();
      rethrow;
    } catch (e) {
      await tempApp.delete();
      throw Exception("Personel oluşturulurken hata: $e");
    }
  }

  // --- 3. ÇIKIŞ YAPMA ---
  Future<void> signOut() async {
    await _auth.signOut();
  }
}