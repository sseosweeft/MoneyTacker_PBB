import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onLihatSemua;
  const HomePage({super.key, required this.onLihatSemua});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: onLihatSemua,
        child: const Text('Lihat Semua Transaksi'),
      ),
    );
  }
}