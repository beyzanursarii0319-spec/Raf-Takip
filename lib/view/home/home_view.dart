import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constant/enum/user_role_enum.dart';
import '../../viewmodel/auth/splash/auth_view_model.dart';
import '../../viewmodel/home/home_view_model.dart';
import 'critical_warning_card.dart';
import 'custom_appbar.dart';
import 'horizontal_shelf_list.dart';
import 'task_tracking_bar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // ViewModel'lere erişim
    final authViewModel = Provider.of<AuthViewModel>(context);
    final homeViewModel = Provider.of<HomeViewModel>(context);
    
    final activeUser = authViewModel.user;
    final screenHeight = MediaQuery.of(context).size.height;

    // Kullanıcı verisi henüz gelmediyse yükleme ekranı göster
    if (activeUser == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Üst Bölüm: AppBar, Profil Menüsü ve Kritik Kart ---
            SizedBox(
              height: screenHeight * 0.45,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // 1. Katman: Arka Plan ve Custom AppBar
                  CustomAppbar(
                    staffName: activeUser.name,
                    height: screenHeight * 0.40,
                    // Sağ üstteki profil ikonunun yerine senin istediğin PopupMenu'yü koyuyoruz
                    profileWidget: _buildProfilePopupMenu(context, authViewModel),
                  ),

                  // 2. Katman: Kritik Stok Uyarı Kartı (AppBar'ın üzerine biniyor)
                  Positioned(
                    bottom: 0,
                    left: 20,
                    right: 20,
                    child: CriticalWarningCard(
                      shelf: homeViewModel.mostCriticalShelf,
                      height: screenHeight * 0.12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

        
            HorizontalShelfList(
              itemCount: homeViewModel.shelves.length,
              shelves: homeViewModel.shelves,
            ),

            const SizedBox(height: 10),

            // --- Alt Bölüm: Görev Takip Çubuğu ---
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TaskTrackingBar(),
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- SENİN İSTEDİĞİN: Profil Resminin Altında Açılan Menü ---
  Widget _buildProfilePopupMenu(BuildContext context, AuthViewModel auth) {
    return PopupMenuButton<String>(
      // Menünün resmin tam altına şık bir şekilde hizalanması için offset
      offset: const Offset(0, 55), 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      onSelected: (value) {
        if (value == 'profile') {
          Navigator.pushNamed(context, '/profile');
        } else if (value == 'logout') {
          auth.logout();
          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
        } else if (value == 'management') {
        Navigator.pushNamed(context, '/userManagement');
        }
      },
      // Menüyü tetikleyen ana görsel (Profil Resmi)
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 2),
        ),
        child: CircleAvatar(
          radius: 22,
          backgroundColor: Colors.grey[200],
          backgroundImage: NetworkImage(auth.user?.profileImageUrl ?? "https://via.placeholder.com/150"),
        ),
      ),
      // Menü içeriği
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              const Icon(Icons.person_pin_rounded, color: Colors.orange, size: 22),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(auth.user?.name ?? "Profilim", 
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const Text("Ayarları Görüntüle", 
                    style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
        const PopupMenuDivider(),
        // SADECE MANAGER ROLÜNDEKİLER GÖREBİLİR
        if (auth.user?.role != UserRole.assistant) 
          const PopupMenuItem(
            value: 'management',
            child: Row(
              children: [
                Icon(Icons.admin_panel_settings_rounded, color: Colors.blueAccent, size: 22),
                SizedBox(width: 12),
                Text("Kullanıcı Yönetimi", style: TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
         const PopupMenuDivider(),
        const PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout_rounded, color: Colors.redAccent, size: 22),
              SizedBox(width: 12),
              Text("Güvenli Çıkış", 
                style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}