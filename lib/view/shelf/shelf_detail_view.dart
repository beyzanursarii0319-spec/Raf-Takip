import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constant/enum/user_role_enum.dart';
import '../../model/shelf_model.dart';
import '../../viewmodel/auth/splash/auth_view_model.dart';
import '../../viewmodel/home/home_view_model.dart';

class ShelfDetailView extends StatelessWidget {
  const ShelfDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final ShelfModel shelf = ModalRoute.of(context)!.settings.arguments as ShelfModel;
    final authProvider = Provider.of<AuthViewModel>(context);
    final homeViewModel = Provider.of<HomeViewModel>(context);
    
    // Kullanıcının rolünü kontrol ediyoruz
    bool isAdmin = authProvider.user?.role != UserRole.assistant;

    return Scaffold(
      appBar: AppBar(
        title: Text("${shelf.type} Detayı"),
        actions: isAdmin ? [
          // ADMIN İÇİN SİLME BUTONU
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => _showDeleteDialog(context, homeViewModel, shelf.uid),
          ),
        ] : null,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Center(
              child: Hero(
                tag: shelf.uid,
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: CachedNetworkImageProvider(shelf.imageUrl),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildInfoRow(Icons.tag, "Raf ID", shelf.uid),
                    const Divider(),
                    _buildInfoRow(Icons.person, "Sorumlu", shelf.staffId),
                    const Divider(),
                    _buildInfoRow(Icons.location_on, "Konum", shelf.location),
                    const Divider(),
                    _buildInfoRow(Icons.battery_charging_full, "Stok Seviyesi", "%${shelf.status}"),
                  ],
                ),
              ),
            ),
            
            const Spacer(),
            
            // ROLE GÖRE BUTON GÖSTERİMİ
            isAdmin 
              ? _buildAdminActions(context, homeViewModel, shelf) // Admin ise Güncelle
              : _buildAssistantAction(context, homeViewModel, shelf), // Personel ise Dolum Yap
              
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- ADMIN AKSİYONLARI (GÜNCELLE) ---
  Widget _buildAdminActions(BuildContext context, HomeViewModel model, ShelfModel shelf) {
    return ElevatedButton.icon(
      onPressed: () => _showEditBottomSheet(context, model, shelf),
      icon: const Icon(Icons.edit, color: Colors.white),
      label: const Text("RAFI DÜZENLE"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  // --- PERSONEL AKSİYONU (DOLUM) ---
  Widget _buildAssistantAction(BuildContext context, HomeViewModel model, ShelfModel shelf) {
    return ElevatedButton.icon(
      onPressed: () {
        model.markAsRefilled(shelf.uid);
        _showSnackBar(context, "Stok güncellendi ve müdüre raporlandı!");
        Navigator.pop(context);
      },
      icon: const Icon(Icons.check_circle, color: Colors.white),
      label: const Text("DOLUM YAPILDI OLARAK İŞARETLE"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  // --- GÜNCELLEME BOTTOM SHEET (PENCERE) ---
  void _showEditBottomSheet(BuildContext context, HomeViewModel model, ShelfModel shelf) {
    final nameController = TextEditingController(text: shelf.name);
    final locationController = TextEditingController(text: shelf.location);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Rafı Güncelle", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Ürün Adı")),
            TextField(controller: locationController, decoration: const InputDecoration(labelText: "Konum")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // TODO: Firebase Update işlemi burada tetiklenecek
                // model.updateShelf(shelf.id, nameController.text, locationController.text);
                Navigator.pop(context);
                _showSnackBar(context, "Raf başarıyla güncellendi!");
              },
              child: const Text("KAYDET"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- SİLME ONAY DİALOGU ---
  void _showDeleteDialog(BuildContext context, HomeViewModel model, String shelfId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Rafı Sil"),
        content: const Text("bu rafı silmek istediğinize emin misiniz? Bu işlem geri alınamaz."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("İPTAL")),
          TextButton(
            onPressed: () {
              // TODO: Firebase Delete işlemi
              // model.deleteShelf(shelfId);
              Navigator.pop(context); // Dialogu kapat
              Navigator.pop(context); // Detay sayfasından çık
              _showSnackBar(context, "Raf silindi.");
            }, 
            child: const Text("SİL", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    );
  }

  // Bilgi satırı ve SnackBar aynı kalabilir...
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange),
          const SizedBox(width: 15),
          Text(label, style: const TextStyle(color: Colors.black54)),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}