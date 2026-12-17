import 'package:flutter/material.dart';
import 'package:rafproje/model/shelf_model.dart';
import 'package:shimmer/shimmer.dart';

class CriticalWarningCard extends StatelessWidget {
  const CriticalWarningCard({super.key, this.shelf, this.height = 100});
  final ShelfModel? shelf; 
  final double height;
  
  @override
  Widget build(BuildContext context) {
    if (shelf == null) return const SizedBox.shrink();
    return Container(
    // KISITLAYICI YÜKSEKLİĞİ KALDIRDIK VEYA ARTIRDIK
    constraints: BoxConstraints(minHeight: height), 
    padding: const EdgeInsets.all(15), // Padding'i biraz daralttık
    decoration: BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    ),
    child: Row(
      spacing: 10,
      children: [
        const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 35),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min, // SADECE İÇERİĞİ KADAR YER KAPLA
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.redAccent,
                highlightColor: Colors.orange,
                child: const Text(
                  "ACİL DOLUM!",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
              const SizedBox(height: 2),
              // Overflow'u önlemek için metni sınırlıyoruz
              Text(
                "${shelf!.uid} - ${shelf!.name}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.black87, fontSize: 13),
              ),
              Text(
                "Stok: %${shelf!.status}",
                style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    ),
  );
  }
}