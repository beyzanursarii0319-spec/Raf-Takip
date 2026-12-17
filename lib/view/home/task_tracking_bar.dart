import 'package:flutter/material.dart';

class TaskTrackingBar extends StatelessWidget {
  const TaskTrackingBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    child: Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Günlük Görev Takibi",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 1. Bekleyenler (Kritik Raflar)
              _buildTaskStat(
                label: "Bekleyen",
                count: "3", // ViewModel'den çekilecek: model.criticalShelfCount
                color: Colors.redAccent,
                icon: Icons.hourglass_empty_rounded,
              ),
              // Dikey Ayraç
              Container(height: 30, width: 1, color: Colors.grey[200]),
              // 2. İşlemdekiler (Sözlü Talimat Verilenler)
              _buildTaskStat(
                label: "İşlemde",
                count: "2",
                color: Colors.orange,
                icon: Icons.directions_run_rounded,
              ),
              // Dikey Ayraç
              Container(height: 30, width: 1, color: Colors.grey[200]),
              // 3. Tamamlananlar (Bugün doldurulanlar)
              _buildTaskStat(
                label: "Biten",
                count: "10",
                color: Colors.green,
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    ),
  );
  }
  
// Şeritteki her bir istatistik birimi için yardımcı widget
Widget _buildTaskStat({
  required String label,
  required String count,
  required Color color,
  required IconData icon,
}) {
  return Column(
    children: [
      Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 5),
          Text(
            count,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.black38,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}
}