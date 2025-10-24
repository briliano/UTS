import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/topbar.dart'; // ✅ Import TopBar

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});

  @override
  State<TasbihPage> createState() => _TasbihPageState();
}

class _TasbihPageState extends State<TasbihPage> {
  int _counter = 0;
  String _currentTime = "";
  String _islamicDate = "";
  String _selectedDzikir = "سُبْحَانَ اللهِ";
  late Timer _timer;

  final List<String> dzikirList = [
    "سُبْحَانَ اللهِ", // Subhanallah
    "الْـحَمْدُ لِلّٰهِ", // Alhamdulillah
    "اللّٰهُ أَكْبَرُ", // Allahu Akbar
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedCounter();
    _startClock();
    _islamicDate = _getIslamicDate();
  }

  /// Simulasi tanggal Islam sederhana
  String _getIslamicDate() {
    final now = DateTime.now();
    final hijriYear = now.year - 579; // pendekatan sederhana
    return "Tanggal ${now.day} / Bulan ${now.month} / Tahun $hijriYear H";
  }

  /// Jalankan jam real-time
  void _startClock() {
    _currentTime = DateFormat('HH:mm:ss').format(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateFormat('HH:mm:ss').format(DateTime.now());
      });
    });
  }

  /// Muat data counter dari penyimpanan lokal
  Future<void> _loadSavedCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('counter') ?? 0;
      _selectedDzikir = prefs.getString('dzikir') ?? "سُبْحَانَ اللهِ";
    });
  }

  /// Simpan data counter ke penyimpanan lokal
  Future<void> _saveCounter() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('counter', _counter);
    await prefs.setString('dzikir', _selectedDzikir);
  }

  void _incrementCounter() {
    setState(() {
      if (_counter < 1000) _counter++;
    });
    _saveCounter();
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
    _saveCounter();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),

      // ✅ Tambahkan TopBar agar bisa kembali
      appBar: const TopBar(showBack: true),

  body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center, // rata tengah
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 100),
        // ======= TANGGAL ISLAM =======
        Text(
          _islamicDate,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.teal,
          ),
        ),

        const SizedBox(height: 8),

        // ======= JAM REAL-TIME =======
        Text(
          _currentTime,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 25),

        // ======= PILIHAN DZIKIR =======
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(25),
          ),
          child: DropdownButton<String>(
            isExpanded: true, // supaya lebar penuh container
            value: _selectedDzikir,
            underline: const SizedBox(),
            dropdownColor: Colors.white,
            icon: const Icon(Icons.arrow_drop_down, color: Colors.teal),
            items: dzikirList
                .map(
                  (dzikir) => DropdownMenuItem<String>(
                    value: dzikir,
                    child: Center( // ✅ Bungkus Text dengan Center
              child: Text(
                dzikir,
                style: const TextStyle(
                  fontSize: 28,
                  fontFamily: 'Amiri',
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center, // tambahan aman
              ),
            ),
          ),
                )
                .toList(),
            onChanged: (value) {
              setState(() {
                _selectedDzikir = value!;
              });
              _saveCounter();
            },
          ),
        ),

        const SizedBox(height: 40),

        // ======= JUMLAH DZIKIR =======
        Text(
          '$_counter',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 150,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 40),

        // ======= TOMBOL FINGERPRINT =======
        Center(
          child: InkWell(
            onTap: _incrementCounter,
            borderRadius: BorderRadius.circular(50),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.fingerprint,
                size: 80,
                color: Colors.teal,
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
      ],
    ),
  ),
),

      // ======= TOMBOL RESET =======
      floatingActionButton: FloatingActionButton(
        onPressed: _resetCounter,
        backgroundColor: Colors.teal.shade100,
        child: const Icon(
          Icons.refresh,
          color: Colors.teal,
        ),
      ),
    );
  }
}
