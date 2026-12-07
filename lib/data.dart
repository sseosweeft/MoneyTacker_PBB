import 'package:flutter/material.dart';

const Color kPurple = Color(0xFF7C3AED);
const Color kPurpleDark = Color(0xFF4C1D95);
const Color kPurpleLight = Color(0xFFA78BFA);
const Color kBg = Color(0xFFF6F2FF);
const Color kGreen = Color(0xFF16A34A);
const Color kRed = Color(0xFFE11D48);

const String kNamaUser = 'Ifa';

class Transaksi {
  final String judul;
  final String kategori;
  final String catatan;
  final int jumlah;
  final bool pemasukan;
  final DateTime tanggal;

  const Transaksi({
    required this.judul,
    required this.kategori,
    required this.jumlah,
    required this.pemasukan,
    required this.tanggal,
    this.catatan = '',
  });
}

const List<String> kKategoriPengeluaran = [
  'Belanja',
  'Makanan',
  'Transportasi',
  'Tagihan',
  'Hiburan',
  'Lainnya',
];

const List<String> kKategoriPemasukan = [
  'Gaji',
  'Freelance',
  'Bonus',
  'Lainnya',
];

const Map<String, IconData> kIkonKategori = {
  'Belanja': Icons.shopping_cart_rounded,
  'Makanan': Icons.restaurant_rounded,
  'Transportasi': Icons.directions_bus_rounded,
  'Tagihan': Icons.receipt_long_rounded,
  'Hiburan': Icons.movie_rounded,
  'Gaji': Icons.payments_rounded,
  'Freelance': Icons.work_rounded,
  'Bonus': Icons.card_giftcard_rounded,
  'Lainnya': Icons.category_rounded,
};

const Map<String, Color> kWarnaKategori = {
  'Belanja': Color(0xFF7C3AED),
  'Makanan': Color(0xFFF59E0B),
  'Transportasi': Color(0xFF0EA5E9),
  'Tagihan': Color(0xFFE11D48),
  'Hiburan': Color(0xFFEC4899),
  'Lainnya': Color(0xFF64748B),
};

final ValueNotifier<List<Transaksi>> store =
    ValueNotifier<List<Transaksi>>(_dataAwal());

List<Transaksi> _dataAwal() {
  final now = DateTime.now();
  final list = <Transaksi>[
    Transaksi(
      judul: 'Belanja Bulanan',
      kategori: 'Belanja',
      jumlah: 300000,
      pemasukan: false,
      tanggal: DateTime(now.year, now.month, now.day, 10, 30),
    ),
    Transaksi(
      judul: 'Makan Siang',
      kategori: 'Makanan',
      jumlah: 50000,
      pemasukan: false,
      tanggal: DateTime(now.year, now.month, now.day, 12, 15)
          .subtract(const Duration(days: 1)),
    ),
    Transaksi(
      judul: 'Bayar Internet',
      kategori: 'Tagihan',
      jumlah: 200000,
      pemasukan: false,
      tanggal: DateTime(2026, 11, 22, 9, 0),
    ),
    Transaksi(
      judul: 'Ongkos Transport',
      kategori: 'Transportasi',
      jumlah: 150000,
      pemasukan: false,
      tanggal: DateTime(2026, 11, 21, 8, 0),
    ),
    Transaksi(
      judul: 'Freelance',
      kategori: 'Freelance',
      jumlah: 500000,
      pemasukan: true,
      tanggal: DateTime(2026, 11, 20, 14, 0),
    ),
    Transaksi(
      judul: 'Uang Saku',
      kategori: 'Gaji',
      jumlah: 2000000,
      pemasukan: true,
      tanggal: DateTime(2026, 11, 1, 8, 0),
    ),
  ];
  list.sort((a, b) => b.tanggal.compareTo(a.tanggal));
  return list;
}

void tambahTransaksi(Transaksi t) {
  final list = [...store.value, t]
    ..sort((a, b) => b.tanggal.compareTo(a.tanggal));
  store.value = list;
}

void hapusTransaksi(Transaksi t) {
  store.value = store.value.where((e) => !identical(e, t)).toList();
}

int hitungTotal(List<Transaksi> list, bool pemasukan) => list
    .where((t) => t.pemasukan == pemasukan)
    .fold<int>(0, (s, t) => s + t.jumlah);

String rupiah(int nilai) {
  final s = nilai.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}

const List<String> _bulan = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

String tanggalPendek(DateTime d) => '${d.day} ${_bulan[d.month - 1]} ${d.year}';

String tanggalLabel(DateTime d) {
  final n = DateTime.now();
  final a = DateTime(d.year, d.month, d.day);
  final b = DateTime(n.year, n.month, n.day);
  final selisih = b.difference(a).inDays;
  final jam =
      '${d.hour.toString().padLeft(2, '0')}.${d.minute.toString().padLeft(2, '0')}';
  if (selisih == 0) return 'Hari ini, $jam';
  if (selisih == 1) return 'Kemarin, $jam';
  return tanggalPendek(d);
}

class PageHeader extends StatelessWidget {
  final String title;
  final Widget? child;

  const PageHeader({super.key, required this.title, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kPurpleDark, kPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (child != null) ...[
                const SizedBox(height: 14),
                child!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class KartuPutih extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const KartuPutih({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kPurple.withOpacity(0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class TransaksiTile extends StatelessWidget {
  final Transaksi data;
  final VoidCallback? onHapus;

  const TransaksiTile({super.key, required this.data, this.onHapus});

  @override
  Widget build(BuildContext context) {
    final warna = data.pemasukan ? kGreen : kRed;
    final tanda = data.pemasukan ? '+' : '-';

    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: kPurple.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 14, right: 6, top: 2, bottom: 2),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: kPurple.withOpacity(0.10),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            kIkonKategori[data.kategori] ?? Icons.category_rounded,
            color: kPurple,
          ),
        ),
        title: Text(
          data.judul,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700, color: kPurpleDark),
        ),
        subtitle: Text(
          '${data.kategori} • ${tanggalLabel(data.tanggal)}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$tanda ${rupiah(data.jumlah)}',
              style: TextStyle(color: warna, fontWeight: FontWeight.w800, fontSize: 13),
            ),
            if (onHapus != null)
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, size: 20),
                onSelected: (_) => onHapus!(),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'hapus', child: Text('Hapus')),
                ],
              )
            else
              const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}