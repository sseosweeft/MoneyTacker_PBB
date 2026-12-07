import 'package:flutter/material.dart';
import '../data.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  void _segera(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fitur ini segera hadir')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menu = <_MenuItem>[
      _MenuItem(Icons.category_rounded, 'Kategori Transaksi', () => _segera(context)),
      _MenuItem(Icons.settings_rounded, 'Pengaturan', () => _segera(context)),
      _MenuItem(Icons.cloud_upload_rounded, 'Backup & Sinkron', () => _segera(context)),
      _MenuItem(Icons.info_rounded, 'Tentang Aplikasi', () {
        showAboutDialog(
          context: context,
          applicationName: 'Money Tracker',
          applicationVersion: '1.0.0',
          children: const [Text('Aplikasi pencatat keuangan sederhana.')],
        );
      }),
    ];

    return Column(
      children: [
        PageHeader(
          title: 'Profil',
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white,
                child: Text(
                  kNamaUser.isNotEmpty ? kNamaUser[0].toUpperCase() : '?',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: kPurple,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      kNamaUser,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Mahasiswa',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            children: [
              KartuPutih(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    for (var i = 0; i < menu.length; i++) ...[
                      ListTile(
                        leading: Icon(menu[i].ikon, color: kPurple),
                        title: Text(menu[i].label),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: menu[i].onTap,
                      ),
                      if (i < menu.length - 1) const Divider(height: 1),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              KartuPutih(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: const Icon(Icons.logout_rounded, color: kRed),
                  title: const Text('Keluar', style: TextStyle(color: kRed)),
                  onTap: () => _segera(context),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuItem {
  final IconData ikon;
  final String label;
  final VoidCallback onTap;
  _MenuItem(this.ikon, this.label, this.onTap);
}