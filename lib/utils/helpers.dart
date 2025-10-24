import 'package:intl/intl.dart';

class Helpers {
  /// 🔹 Mengembalikan waktu sekarang dalam format jam:menit:detik
  static String getCurrentTime() {
    final now = DateTime.now();
    return DateFormat('HH:mm:ss').format(now);
  }

  /// 🔹 Mengembalikan tanggal hari ini (format: Senin, 22 Oktober 2025)
  static String getCurrentDate() {
    final now = DateTime.now();
    return DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(now);
  }

  /// 🔹 Data waktu sholat sederhana (bisa diganti dengan API di masa depan)
  static Map<String, String> prayerTimes = {
    "Subuh": "04:20",
    "Dzuhur": "12:10",
    "Ashar": "15:20",
    "Maghrib": "18:05",
    "Isya": "19:20",
  };

  /// 🔹 Menentukan sholat berikutnya berdasarkan waktu sekarang
  static String getNextPrayer() {
    final now = DateTime.now();
    for (var entry in prayerTimes.entries) {
      final parts = entry.value.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final time = DateTime(now.year, now.month, now.day, hour, minute);
      if (time.isAfter(now)) {
        return '${entry.key} • ${entry.value}';
      }
    }
    // Kalau semua sudah lewat, tampilkan Subuh besok
    return 'Subuh • ${prayerTimes["Subuh"]} (besok)';
  }
}
