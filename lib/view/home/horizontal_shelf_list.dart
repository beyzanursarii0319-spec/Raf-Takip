import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../model/shelf_model.dart';

class HorizontalShelfList extends StatelessWidget {
  const HorizontalShelfList({super.key, required this.itemCount, required this.shelves});
  final int itemCount;
  final List<ShelfModel> shelves;
  @override
  Widget build(BuildContext context) {
    return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Text(
          "Raflar",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
      SizedBox(
        height: 180, // Kartların yüksekliği
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          itemCount: itemCount,
          itemBuilder: (context, index) {
            final shelf = shelves[index];
            return GestureDetector(
              onTap: () {
                // Raf detay sayfasına yönlendirme
                Navigator.pushNamed(context, '/shelfDetail', arguments: shelf);
              },
              child: Container(
                width: 130, // Kart genişliği (Dikdörtgen form için)
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 1. Ortada Rafın İkonu/Resmi
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFEF7EA), // Arka plan pastel turuncu
                        image: DecorationImage(
                          image: CachedNetworkImageProvider(shelf.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    // 2. Altında Rafın Adı
                    Text(
                      shelf.type,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 5),
                    // Durum Göstergesi (Küçük bir nokta veya yüzde)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: shelf.status < 20 ? Colors.red.shade50 : Colors.green.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "%${shelf.status}",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: shelf.status < 20 ? Colors.red : Colors.green,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
  }
}
