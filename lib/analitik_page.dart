import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data.dart';

class AnalitikPage extends StatelessWidget {
  const AnalitikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Transaksi>>(
      valueListenable: store,
      builder: (context, list, _) {
        final masuk = hitungTotal(list, true);
        final keluar = hitungTotal(list, false);

        final perKategori = <String, int>{};
        for (final t in list.where((t) => !t.pemasukan)) {
          perKategori[t.kategori] = (perKategori[t.kategori] ?? 0) + t.jumlah;
        }
        final entri = perKategori.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        return Column(
          children: [
            const PageHeader(title: 'Analitik'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                children: [
                  KartuPutih(
                    child: Column(
                      children: [
                        _BarisRingkasan(
                          label: 'Pemasukan',
                          nilai: masuk,
                          warna: kGreen,
                          ikon: Icons.south_west_rounded,
                        ),
                        const Divider(height: 24),
                        _BarisRingkasan(
                          label: 'Pengeluaran',
                          nilai: keluar,
                          warna: kRed,
                          ikon: Icons.north_east_rounded,
                        ),
                        const Divider(height: 24),
                        _BarisRingkasan(
                          label: 'Saldo',
                          nilai: masuk - keluar,
                          warna: kPurple,
                          ikon: Icons.account_balance_wallet_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  KartuPutih(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Pengeluaran per Kategori',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: kPurpleDark,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (entri.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Center(child: Text('Belum ada pengeluaran')),
                          )
                        else
                          Row(
                            children: [
                              SizedBox(
                                width: 150,
                                height: 150,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CustomPaint(
                                      size: const Size(150, 150),
                                      painter: _DonutPainter(
                                        nilai: entri
                                            .map((e) => e.value.toDouble())
                                            .toList(),
                                        warna: entri
                                            .map((e) =>
                                                kWarnaKategori[e.key] ??
                                                kPurpleLight)
                                            .toList(),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(34),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Text(
                                            'Total',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.black54,
                                            ),
                                          ),
                                          FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              rupiah(keluar),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w800,
                                                color: kPurpleDark,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  children: entri.map((e) {
                                    final persen =
                                        (e.value * 100 / keluar).round();
                                    return Padding(
                                      padding:
                                          const EdgeInsets.symmetric(vertical: 4),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 10,
                                            height: 10,
                                            decoration: BoxDecoration(
                                              color: kWarnaKategori[e.key] ??
                                                  kPurpleLight,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              e.key,
                                              style:
                                                  const TextStyle(fontSize: 13),
                                            ),
                                          ),
                                          Text(
                                            '$persen%',
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BarisRingkasan extends StatelessWidget {
  final String label;
  final int nilai;
  final Color warna;
  final IconData ikon;

  const _BarisRingkasan({
    required this.label,
    required this.nilai,
    required this.warna,
    required this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: warna.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(ikon, color: warna, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Text(
          rupiah(nilai),
          style: TextStyle(color: warna, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<double> nilai;
  final List<Color> warna;

  _DonutPainter({required this.nilai, required this.warna});

  @override
  void paint(Canvas canvas, Size size) {
    final total = nilai.fold<double>(0, (a, b) => a + b);
    if (total <= 0) return;

    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.width / 2 - 14,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 26;

    final gap = nilai.length > 1 ? 0.04 : 0.0;
    var start = -math.pi / 2;
    for (var i = 0; i < nilai.length; i++) {
      final sweep = nilai[i] / total * 2 * math.pi;
      paint.color = warna[i];
      canvas.drawArc(rect, start + gap / 2, sweep - gap, false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter old) =>
      old.nilai != nilai || old.warna != warna;
}