import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rafproje/core/constant/image/image_constant.dart';
import 'package:rafproje/viewmodel/auth/login/login_view_model.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<LoginViewModel>(context);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFFEF7EA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Üst Kısım: Görsel (Yüksekliği biraz daraltıldı formun sığması için)
            SizedBox(
              height: screenHeight * 0.55,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(ImageItems.shelf1.imagePath),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 25,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Hoş Geldiniz", 
                          style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Colors.white, 
                          shadows: [Shadow(blurRadius: 10, color: Colors.black45, offset: Offset(2, 2))])),
                        Text("Personel hesabınızla giriş yapın", 
                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Giriş Formu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
              child: Column(
                children: [
                  // E-posta alanı
                  TextFormField(
                    controller: model.emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: "E-posta veya Personel Kodu",
                      prefixIcon: const Icon(Icons.person, color: Color(0xFFFFB347)),
                      filled: true,
                      fillColor: Colors.white,
                      errorText: model.emailError,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Şifre alanı
                  TextFormField(
                    controller: model.passwordController,
                    obscureText: !model.isPasswordVisible,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => model.login(context),
                    decoration: InputDecoration(
                      hintText: "Şifre",
                      prefixIcon: const Icon(Icons.lock, color: Color(0xFFFFB347)),
                      filled: true,
                      fillColor: Colors.white,
                      errorText: model.passwordError,
                      suffixIcon: IconButton(
                        icon: Icon(model.isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: const Color(0xFFFFB347)),
                        onPressed: () => model.togglePasswordVisibility(),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                    ),
                  ),

                  // Genel Hata Mesajı (Yanlış şifre vb.)
                  if (model.generalError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Text(
                        model.generalError!, 
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                      ),
                    ),

                  const SizedBox(height: 30),

                  // Giriş Butonu
                  ElevatedButton(
                    onPressed: model.isLoading ? null : () => model.login(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB347),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: model.isLoading 
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text("Giriş Yap", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}