import 'package:flutter/material.dart';
import '../data.dart';

class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});

  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  int _filter = 0; // 0 semua, 1 pemasukan, 2 pengeluaran

  static const _label = ['Semua', 'Pemasukan', 'Pengeluaran'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PageHeader(
          title: 'Daftar Transaksi',
          child: Row(
            children: List.generate(_label.length, (i) {
              final aktif = _filter == i;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(_label[i]),
                  selected: aktif,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _filter = i),
                  selectedColor: Colors.white,
                  backgroundColor: Colors.white24,
                  side: BorderSide.none,
                  labelStyle: TextStyle(
                    color: aktif ? kPurple : Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            }),
          ),
        ),
        Expanded(
          child: ValueListenableBuilder<List<Transaksi>>(
            valueListenable: store,
            builder: (context, list, _) {
              final tampil = list.where((t) {
                if (_filter == 1) return t.pemasukan;
                if (_filter == 2) return !t.pemasukan;
                return true;
              }).toList();

              if (tampil.isEmpty) {
                return const Center(child: Text('Belum ada transaksi'));
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                itemCount: tampil.length,
                itemBuilder: (context, i) {
                  final t = tampil[i];
                  return TransaksiTile(
                    data: t,
                    onHapus: () {
                      hapusTransaksi(t);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Transaksi dihapus')),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}