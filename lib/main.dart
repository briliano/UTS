import 'package:flutter/material.dart';
import 'package:taubat_app1/pages/tasbih_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/panduan_ibadah_page.dart';
import 'pages/sholawat_dzikir_page.dart';
import 'pages/profil_page.dart';

void main() {
  runApp(const TaubatApp());
}

class TaubatApp extends StatelessWidget {
  const TaubatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taubat App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF7FAF8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
        fontFamily: 'Poppins',
      ),
      // 🔹 Rute utama aplikasi
      routes: {
        '/': (context) => const DashboardPage(),
        '/panduan': (context) => const PanduanIbadahPage(),
        '/dzikir': (context) => const SholawatDzikirPage(),
         '/tasbih': (context) => const TasbihPage(), 
        '/profil': (context) => const ProfilPage(),
      },
    );
  }
}
