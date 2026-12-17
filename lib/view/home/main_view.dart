import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rafproje/view/report/report_view.dart';
import 'home_view.dart';
import '../shelf/shelves_view.dart';
import '../../viewmodel/home/home_view_model.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  // Sayfaları liste olarak tutuyoruz
  static const List<Widget> _pages = [
    HomeView(),       // İndex 0: Panel
    AllShelvesView(), // İndex 1: Raflar
    ReportView(),    // İndex 2: Geçmiş
  ];

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<HomeViewModel>(context);

    return Scaffold(
      // Seçili indekse göre sayfayı gövdeye getirir
      body: _pages[model.currentTabIndex], 
      
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: model.currentTabIndex,
        onTap: (index) => model.setTabIndex(index),
        selectedItemColor: const Color(0xFFFFB347), // Senin pastel turuncu
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: "Panel"),
          BottomNavigationBarItem(icon: Icon(Icons.shelves), label: "Raflar"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_rounded), label: "Geçmiş"),
        ],
      ),
    );
  }
}