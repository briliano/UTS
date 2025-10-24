import 'package:flutter/material.dart';
import '../widgets/topbar.dart';


class SholawatDzikirPage extends StatelessWidget {
  const SholawatDzikirPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBar(showBack: true),
      backgroundColor: const Color(0xFFF7FAF8),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sholawat & Dzikir',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Tombol Dzikir (klik ke TasbihPage)
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/tasbih'); // 🔹 route ke tasbih_page.dart
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.fingerprint_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'Dzikir',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: Colors.teal,
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Contoh sholawat lainnya
            const SizedBox(height: 8),
            _sholawatItem('Sholawat Nariyah', Icons.music_note),
            _sholawatItem('Sholawat Badar', Icons.music_note),
            _sholawatItem('Sholawat Tafrijiyah', Icons.music_note),
            _sholawatItem('Sholawat Munjiyat', Icons.music_note),
          ],
        ),
      ),
    );
  }

  // 🔸 Widget mini untuk daftar sholawat
  Widget _sholawatItem(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04), // ✅ perbaikan
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.teal),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 18,
            color: Colors.teal,
          ),
        ],
      ),
    );
  }
}
