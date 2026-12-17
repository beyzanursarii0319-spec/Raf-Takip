import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constant/management/firebase_options.dart';
import 'view/auth/login/login_view.dart';
import 'view/auth/splash/splash_view.dart';
import 'view/home/main_view.dart';
import 'view/profile/profile_view.dart';
import 'view/shelf/shelf_detail_view.dart';
import 'view/usermanagment/user_managment_view.dart';
import 'viewmodel/auth/login/login_view_model.dart';
import 'viewmodel/auth/splash/auth_view_model.dart';
import 'viewmodel/auth/splash/splash_view_model.dart';
import 'viewmodel/home/home_view_model.dart';
import 'viewmodel/report/report_view_model.dart';
import 'viewmodel/shelf/shelf_detail_view_model.dart';
import 'viewmodel/usermanagment/user_managment_view_model.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase kullanacağın için burası ileride aktif olacak:
   await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        // Uygulama başladığında ayağa kalkacak tüm ViewModel'ler
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()), 
        ChangeNotifierProvider(create: (_) => ReportViewModel()),
        ChangeNotifierProvider(create: (_) => UserManagementViewModel()),
        ChangeNotifierProvider(create: (context) => ShelfDetailViewModel(Provider.of<HomeViewModel>(context, listen: false))),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Shelf System',
      debugShowCheckedModeBanner: false,
      
      // Pastel Turuncu Ağırlıklı Tema Ayarları
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFFEF7EA), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 247, 240, 235), 
          centerTitle: true,
          elevation: 0,
        ),
        // Butonların genel stili
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 255, 192, 104),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
      ),

      // Başlangıç rotası Splash Screen
      initialRoute: '/',

      // Uygulama Rotaları
      routes: {
        '/': (context) => const SplashView(),
        '/login': (context) => const LoginView(),
        '/home': (context) => const MainView(), 
        '/shelfDetail': (context) => const ShelfDetailView(),
        '/profile': (context) => const ProfileView(),
        '/userManagement': (context) => const UserManagementView(),
      },
    );
  }
}