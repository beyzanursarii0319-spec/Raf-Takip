import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/report/report_view_model.dart';

class ReportView extends StatefulWidget {
  const ReportView({super.key});

  @override
  State<ReportView> createState() => _ReportViewState();
}

class _ReportViewState extends State<ReportView> {
  @override
  void initState() {
    super.initState();
    // Sayfa ilk açıldığında verileri otomatik çek
    Future.microtask(() => context.read<ReportViewModel>().fetchLogs());
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ReportViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("İşlem Geçmişi"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.fetchLogs(),
          )
        ],
      ),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : RefreshIndicator(
              onRefresh: () => viewModel.fetchLogs(),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  // 1. Özet İstatistik Kartları
                  _buildQuickStats(viewModel),
                  
                  const SizedBox(height: 25),
                  
                  // 2. Başlık
                  const Text(
                    "Son Aktiviteler",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),

                  // 3. Log Listesi
                  ...viewModel.logs.map((log) => _buildLogCard(log)).toList(),
                ],
              ),
            ),
    );
  }

  // --- İSTATİSTİK KARTLARI ---
  Widget _buildQuickStats(ReportViewModel vm) {
    return Row(
      children: [
        _statBox("Başarılı Dolum", "${vm.totalRefills}", Colors.green),
        const SizedBox(width: 15),
        _statBox("Kritik Uyarı", "${vm.totalCriticals}", Colors.redAccent),
      ],
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  // --- LOG KARTI ---
  Widget _buildLogCard(dynamic log) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: log.eventColor.withOpacity(0.1),
          child: Icon(log.eventIcon, color: log.eventColor, size: 20),
        ),
        title: Text(
          log.shelfName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text("${log.staffName}: ${log.description}", style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 4),
            Text(log.formattedDate, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}