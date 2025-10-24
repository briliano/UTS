import 'package:flutter/material.dart';
import '../widgets/topbar.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(showBack: true), // ✅ top bar juga tampil
      body: const Center(
        child: Text('Halaman Profil Pengguna'),
      ),
    );
  }
}
