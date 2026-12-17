import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constant/enum/user_role_enum.dart';
import '../../model/shelf_model.dart';
import '../../viewmodel/auth/splash/auth_view_model.dart';
import '../../viewmodel/home/home_view_model.dart';

class AllShelvesView extends StatelessWidget {
  const AllShelvesView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<HomeViewModel>(context);
    final authProvider = Provider.of<AuthViewModel>(context);
    
    // Sadece müdür ise butonu göster
    bool isAdmin = authProvider.user?.role != UserRole.assistant;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tüm Raflar"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      // --- ADMİN İÇİN EKLEME BUTONU ---
      floatingActionButton: isAdmin 
          ? FloatingActionButton.extended(
              onPressed: () => _showAddShelfSheet(context, model),
              label: const Text("Yeni Raf"),
              icon: const Icon(Icons.add_business_rounded),
              backgroundColor: Colors.orange,
            )
          : null,
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 10, bottom: 80), // FAB kapanmasın diye bottom padding
        itemCount: model.shelves.length,
        itemBuilder: (context, index) {
          final shelf = model.shelves[index];
          return _buildShelfHorizontalCard(context, shelf);
        },
      ),
    );
  }

  // --- YENİ RAF EKLEME FORMU (BOTTOM SHEET) ---
  void _showAddShelfSheet(BuildContext context, HomeViewModel model) {
    final nameController = TextEditingController();
    final typeController = TextEditingController();
    final locationController = TextEditingController();
    final staffIdController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Klavye açılınca formun yukarı kayması için
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 25,
          right: 25,
          top: 25,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Yeni Raf Tanımla",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildTextField(nameController, "Ürün Adı (Örn: Domates Konservesi)", Icons.shopping_bag),
              _buildTextField(typeController, "Ürün Tipi (Örn: Domates)", Icons.category),
              _buildTextField(locationController, "Konum (Örn: A1 Reyonu)", Icons.place),
              _buildTextField(staffIdController, "Sorumlu Personel ID", Icons.person_pin),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // TODO: Firebase'e yeni raf ekleme işlemi
                  // model.addNewShelf(name: nameController.text, ...);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Yeni raf başarıyla eklendi!")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("SİSTEME KAYDET"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.orange),
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[50],
        ),
      ),
    );
  }

  // --- Senin İstediğin Yatay Kart Tasarımı ---
  Widget _buildShelfHorizontalCard(BuildContext context,ShelfModel shelf) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/shelfDetail', arguments: shelf),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // 1. Ürün İkonu
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF7EA),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: CachedNetworkImage(
                  imageUrl: shelf.imageUrl,
                  placeholder: (context, url) => const CircularProgressIndicator(), // Yüklenirken
                  errorWidget: (context, url, error) => const Icon(Icons.error),    // Hata oluşursa
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 15),

            // 2. Orta Kısım: İsim ve Konum
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shelf.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    shelf.location,
                    style: const TextStyle(fontSize: 12, color: Colors.black38),
                  ),
                ],
              ),
            ),

            // 3. Sağ Taraf: Doluluk Yüzdesi
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "%${shelf.status}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: shelf.statusColor
                  ),
                ),
                const SizedBox(height: 8),
                // Küçük Durum Çubuğu
                _buildProgressBar(shelf.status.toDouble(), shelf.isCritical),
              ],
            ),
            const SizedBox(width: 5),
            const Icon(Icons.chevron_right, color: Colors.black12),
          ],
        ),
      ),
    );
  }

  // Şıklık katan küçük ilerleme çubuğu
  Widget _buildProgressBar(double status, bool isCritical) {
    return Container(
      width: 45,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(2),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 45 * (status / 100),
          decoration: BoxDecoration(
            color: isCritical ? Colors.redAccent : Colors.green,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}
