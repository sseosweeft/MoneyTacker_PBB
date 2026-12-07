
import 'package:flutter/material.dart';
import 'data.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onLihatSemua;

  const HomePage({
    super.key,
    required this.onLihatSemua,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Transaksi>>(
      valueListenable: store,
      builder: (context, transaksi, child) {
        final sekarang = DateTime.now();

        // Mengambil transaksi bulan ini
        final transaksiBulanIni = transaksi.where((t) =>
            t.tanggal.month == sekarang.month &&
            t.tanggal.year == sekarang.year).toList();

        // Menghitung total pemasukan dan pengeluaran
        final pemasukan = hitungTotal(transaksiBulanIni, true);
        final pengeluaran = hitungTotal(transaksiBulanIni, false);

        // Menghitung saldo keseluruhan
        final saldo = hitungTotal(transaksi, true) -
            hitungTotal(transaksi, false);

        // Mengambil 3 transaksi terbaru
        final terbaru = transaksi.take(3).toList();

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              PageHeader(
                title: 'Halo, $kNamaUser 👋',
                child: const Text(
                  'Selamat datang di MoneyTracker!',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // KARTU SALDO
                    KartuPutih(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Saldo',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            rupiah(saldo),
                            style: const TextStyle(
                              color: kPurpleDark,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Divider(),
                          const Row(
                            children: [
                              Icon(
                                Icons.account_balance_wallet_rounded,
                                color: kPurple,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Ringkasan keuanganmu',
                                style: TextStyle(
                                  color: kPurple,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // PEMASUKAN DAN PENGELUARAN
                    const Text(
                      'Ringkasan Bulan Ini',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: kPurpleDark,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: _KartuRingkasan(
                            judul: 'Pemasukan',
                            jumlah: pemasukan,
                            ikon: Icons.arrow_downward_rounded,
                            warna: kGreen,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _KartuRingkasan(
                            judul: 'Pengeluaran',
                            jumlah: pengeluaran,
                            ikon: Icons.arrow_upward_rounded,
                            warna: kRed,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // TRANSAKSI TERBARU
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Transaksi Terbaru',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: kPurpleDark,
                          ),
                        ),
                        TextButton(
                          onPressed: onLihatSemua,
                          child: const Text(
                            'Lihat Semua',
                            style: TextStyle(
                              color: kPurple,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (terbaru.isEmpty)
                      const KartuPutih(
                        child: Center(
                          child: Text(
                            'Belum ada transaksi.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      )
                    else
                      ...terbaru.map(
                        (t) => TransaksiTile(data: t),
                      ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// KARTU PEMASUKAN DAN PENGELUARAN
class _KartuRingkasan extends StatelessWidget {
  final String judul;
  final int jumlah;
  final IconData ikon;
  final Color warna;

  const _KartuRingkasan({
    required this.judul,
    required this.jumlah,
    required this.ikon,
    required this.warna,
  });

  @override
  Widget build(BuildContext context) {
    return KartuPutih(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, color: warna, size: 25),
          const SizedBox(height: 10),
          Text(
            judul,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            rupiah(jumlah),
            style: TextStyle(
              color: warna,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
