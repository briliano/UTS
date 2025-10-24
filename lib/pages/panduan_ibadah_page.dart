import 'package:flutter/material.dart';
import '../widgets/topbar.dart';

class PanduanIbadahPage extends StatelessWidget {
  const PanduanIbadahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(showBack: true), // ✅ top bar dengan back button
      body: const Center(
        child: Text('Halaman Panduan Ibadah'),
      ),
    );
  }
}
