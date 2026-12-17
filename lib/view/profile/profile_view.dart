import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodel/auth/splash/auth_view_model.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthViewModel>(context);
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(title: const Text("Profilim"), elevation: 0),
      body:  Column(
            children: [
              const SizedBox(height: 30),
              // Profil Fotoğrafı Alanı
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: user?.profileImageUrl != null 
                        ? CachedNetworkImageProvider(user!.profileImageUrl!) 
                        : const AssetImage("assets/image/default_user.png") as ImageProvider,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        backgroundColor: Colors.orange,
                        child: IconButton(
                          icon: const Icon(Icons.edit, color: Colors.white),
                          onPressed: () =>null // auth.updateProfileImage(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(user?.name ?? "", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text(user?.email ?? "", style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),
              
              // Bilgi Kartları
              _buildProfileTile(Icons.admin_panel_settings, "Rol", user?.role == 'manager' ? "Müdür" : "Müdür Yardımcısı"),
              _buildProfileTile(Icons.fingerprint, "Kullanıcı ID", user?.uid ?? ""),
              
              const Spacer(),
              // Çıkış Butonu
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await auth.logout();
                    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text("GÜVENLİ ÇIKIŞ"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildProfileTile(IconData icon, String title, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
    );
  }
}