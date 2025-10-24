import 'package:flutter/material.dart';
import '../widgets/topbar.dart';
import '../data/dummy_data.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Ambil ukuran layar untuk responsive layout
    final size = MediaQuery.of(context).size;
    final double width = size.width;
    final double cardWidth = width * 0.55; // ukuran horizontal card dinamis

    return Scaffold(
      appBar: const TopBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Banner Sholat & Dzikir (Full Width)
            Container(
              width: double.infinity, // ✅ full kanan kiri
              height: width * 0.35, // tinggi menyesuaikan layar
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2AB3A9), Color(0xFF66D2C5)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pengingat Sholat & Dzikir',
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text('Subuh • 04:20',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.06,
                          fontWeight: FontWeight.bold)),
                  const Spacer(),
                  const Text('Dzikir: Astaghfirullah wa atubu ilaih',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Panduan Ibadah
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Panduan Ibadah',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/panduan'),
                  child: const Text('Lihat Semua'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: width * 0.30, // tinggi menyesuaikan lebar layar
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: DummyData.panduanIbadah.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final data = DummyData.panduanIbadah[i];
                  return _HorizontalCard(
                    width: cardWidth,
                    title: data['title']!,
                    subtitle: data['subtitle']!,
                    icon: Icons.menu_book,
                    bgColor: const Color(0xFFE7F9F4),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Sholawat & Dzikir
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Sholawat & Dzikir',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/dzikir'),
                  child: const Text('Lihat Semua'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: width * 0.30,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: DummyData.sholawatList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final data = DummyData.sholawatList[i];
                  return _HorizontalCard(
                    width: cardWidth,
                    title: data['title']!,
                    subtitle: data['subtitle']!,
                    icon: Icons.music_note,
                    bgColor: Colors.white,
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Hari Besar Islam
            const Text('Keutamaan Hari Besar',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: width < 600 ? 2 : 3, // ✅ adaptif untuk tablet
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: width < 400 ? 1.2 : 1.7,
              ),
              itemCount: DummyData.hariBesar.length,
              itemBuilder: (context, i) {
                final data = DummyData.hariBesar[i];
                return _HariBesarCard(
                  title: data['title']!,
                  date: data['date']!,
                  keutamaan: data['keutamaan']!,
                );
              },
            ),

            const SizedBox(height: 30),

            // 🔹 Footer
            const Center(
              child: Text('v1.0.0 © 2025 Aplikasi Taubat',
                  style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),

      // 🔹 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.teal.shade700,
        unselectedItemColor: Colors.black45,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/panduan');
          if (index == 2) Navigator.pushNamed(context, '/dzikir');
          if (index == 3) Navigator.pushNamed(context, '/profil');
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.book_outlined), label: 'Panduan'),
          BottomNavigationBarItem(
              icon: Icon(Icons.mosque_outlined), label: 'Dzikir'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

// ------------------ Komponen Mini ------------------

class _HorizontalCard extends StatelessWidget {
  final double width;
  final String title, subtitle;
  final IconData icon;
  final Color bgColor;

  const _HorizontalCard({
    required this.width,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.teal),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HariBesarCard extends StatelessWidget {
  final String title, date, keutamaan;
  const _HariBesarCard(
      {required this.title, required this.date, required this.keutamaan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFFFFF7EA), Color(0xFFFFF1D6)]),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(date,
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const Spacer(),
          Text(keutamaan,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
