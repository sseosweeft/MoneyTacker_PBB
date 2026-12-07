import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data.dart';

class TambahPage extends StatefulWidget {
  const TambahPage({super.key});

  @override
  State<TambahPage> createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  final _formKey = GlobalKey<FormState>();
  final _judul = TextEditingController();
  final _nominal = TextEditingController();
  final _catatan = TextEditingController();

  bool _pemasukan = false;
  String _kategori = kKategoriPengeluaran.first;
  DateTime _tanggal = DateTime.now();

  List<String> get _daftarKategori =>
      _pemasukan ? kKategoriPemasukan : kKategoriPengeluaran;

  @override
  void dispose() {
    _judul.dispose();
    _nominal.dispose();
    _catatan.dispose();
    super.dispose();
  }

  InputDecoration _dekor(String label, IconData ikon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(ikon, color: kPurple),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kPurple, width: 1.5),
      ),
    );
  }

  Future<void> _pilihTanggal() async {
    final p = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (p != null) setState(() => _tanggal = p);
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();

    tambahTransaksi(
      Transaksi(
        judul: _judul.text.trim(),
        kategori: _kategori,
        catatan: _catatan.text.trim(),
        jumlah: int.parse(_nominal.text),
        pemasukan: _pemasukan,
        tanggal: DateTime(
          _tanggal.year,
          _tanggal.month,
          _tanggal.day,
          now.hour,
          now.minute,
        ),
      ),
    );

    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('Transaksi berhasil disimpan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        backgroundColor: kPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Tambah Transaksi',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Pengeluaran'),
                      icon: Icon(Icons.north_east_rounded),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Pemasukan'),
                      icon: Icon(Icons.south_west_rounded),
                    ),
                  ],
                  selected: {_pemasukan},
                  onSelectionChanged: (s) {
                    setState(() {
                      _pemasukan = s.first;
                      _kategori = _daftarKategori.first;
                    });
                  },
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: kPurple,
                    selectedForegroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _judul,
                decoration: _dekor('Nama Transaksi', Icons.edit_rounded),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _kategori,
                decoration: _dekor('Kategori', Icons.category_rounded),
                items: _daftarKategori
                    .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _kategori = v);
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _nominal,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(12),
                ],
                decoration: _dekor('Nominal (Rp)', Icons.payments_rounded),
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  if (n == null || n <= 0) return 'Masukkan nominal yang valid';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              InkWell(
                onTap: _pilihTanggal,
                borderRadius: BorderRadius.circular(14),
                child: InputDecorator(
                  decoration: _dekor('Tanggal', Icons.calendar_month_rounded),
                  child: Text(tanggalPendek(_tanggal)),
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _catatan,
                maxLines: 3,
                decoration: _dekor('Catatan (opsional)', Icons.notes_rounded),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _simpan,
                  icon: const Icon(Icons.save_rounded),
                  label: const Text(
                    'Simpan',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}