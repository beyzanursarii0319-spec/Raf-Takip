import 'package:flutter/material.dart';
import 'package:rafproje/core/constant/image/image_constant.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({
    super.key,
    this.height = 200,
    this.staffName = "John Doe",
    this.profileWidget, // Dışarıdan gelecek PopupMenuButton için ekledik
  });

  final double height;
  final String staffName;
  final Widget? profileWidget; // Profil menüsünü buraya yerleştireceğiz

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageItems.home1.imagePath),
          fit: BoxFit.cover,
        ),
      ),
      // Arka plan resminin üzerine hafif bir karartma (Gradient) ekleyerek 
      // yazıların daha okunaklı olmasını sağlıyoruz.
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.6),
              Colors.transparent,
            ],
          ),
        ),
        padding: const EdgeInsets.only(top: 55, left: 20, right: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- PROFİL VE İSİM ALANI ---
            Row(
              children: [
                // Eğer dışarıdan bir profileWidget gelmişse (PopupMenu) onu göster, 
                // gelmemişse varsayılan sabit ikonu göster.
                profileWidget ??
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white24,
                      child: const Icon(Icons.person, color: Colors.orange, size: 20),
                    ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Hoş geldin,",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      staffName,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            
            // --- BİLDİRİM İKONU ---
            // İleride bildirim sayısını göstermek için burayı Badge ile sarmalayabilirsin.
            IconButton(
              icon: const Icon(Icons.notifications_active_outlined, color: Colors.white, size: 26),
              onPressed: () {
                // Bildirimler sayfasına yönlendirme veya hızlı bakış paneli
              },
            ),
          ],
        ),
      ),
    );
  }
}