import 'package:flutter/material.dart';
import 'data.dart';
import 'home_page.dart';
import 'analitik_page.dart';
import 'transaksi_page.dart';
import 'profil_page.dart';
import 'tambah_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = 0;

  void _bukaTambah() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TambahPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final halaman = <Widget>[
      HomePage(onLihatSemua: () => setState(() => _index = 2)),
      const AnalitikPage(),
      const TransaksiPage(),
      const ProfilPage(),
    ];

    return Scaffold(
      backgroundColor: kBg,
      extendBody: true,
      body: IndexedStack(index: _index, children: halaman),
      floatingActionButton: Container(
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [kPurpleLight, kPurple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: kPurple.withOpacity(0.45),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: _bukaTambah,
          backgroundColor: Colors.transparent,
          elevation: 0,
          focusElevation: 0,
          hoverElevation: 0,
          highlightElevation: 0,
          shape: const CircleBorder(),
          child: const Icon(Icons.add_rounded, size: 34, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Colors.white,
        elevation: 12,
        shadowColor: kPurple,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              ikon: Icons.home_rounded,
              label: 'Beranda',
              aktif: _index == 0,
              onTap: () => setState(() => _index = 0),
            ),
            _NavItem(
              ikon: Icons.bar_chart_rounded,
              label: 'Analitik',
              aktif: _index == 1,
              onTap: () => setState(() => _index = 1),
            ),
            const SizedBox(width: 48),
            _NavItem(
              ikon: Icons.receipt_long_rounded,
              label: 'Transaksi',
              aktif: _index == 2,
              onTap: () => setState(() => _index = 2),
            ),
            _NavItem(
              ikon: Icons.person_rounded,
              label: 'Profil',
              aktif: _index == 3,
              onTap: () => setState(() => _index = 3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData ikon;
  final String label;
  final bool aktif;
  final VoidCallback onTap;

  const _NavItem({
    required this.ikon,
    required this.label,
    required this.onTap,
    this.aktif = false,
  });

  @override
  Widget build(BuildContext context) {
    final warna = aktif ? kPurple : Colors.grey;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, color: warna),
            Text(
              label,
              style: TextStyle(
                color: warna,
                fontSize: 11,
                fontWeight: aktif ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}