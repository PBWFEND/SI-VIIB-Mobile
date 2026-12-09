// Tugas 13 — Testing, Debugging, dan Perbaikan (Usaha Mikro Dimsum Mentai - Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'validators/pesanan_validator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — Testing & Bug Fixes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HalamanPemesananTestingPage(),
    );
  }
}

class ItemPesanan {
  const ItemPesanan({
    required this.id,
    required this.namaPemesan,
    required this.nomorWhatsApp,
    required this.varianMenu,
    required this.jumlahPorsi,
    required this.totalHarga,
  });

  final int id;
  final String namaPemesan;
  final String nomorWhatsApp;
  final String varianMenu;
  final int jumlahPorsi;
  final int totalHarga;
}

class HalamanPemesananTestingPage extends StatefulWidget {
  const HalamanPemesananTestingPage({super.key});

  @override
  State<HalamanPemesananTestingPage> createState() =>
      _HalamanPemesananTestingPageState();
}

class _HalamanPemesananTestingPageState
    extends State<HalamanPemesananTestingPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _waController = TextEditingController();
  final _porsiController = TextEditingController(text: '2');

  static const Map<String, int> _daftarHargaMenu = {
    'Dimsum Ayam Mentai (Isi 6)': 25000,
    'Dimsum Udang Keju Mentai (Isi 6)': 28000,
    'Platter Party Mentai (Isi 16)': 65000,
  };

  String _varianDipilih = 'Dimsum Ayam Mentai (Isi 6)';
  bool _sedangMenyimpan = false;
  bool _urutanTerbaruDiAtas = false;
  int _counterId = 1;
  String? _pesanErrorSimulasi;

  final List<ItemPesanan> _daftarPesanan = [];

  @override
  void dispose() {
    _namaController.dispose();
    _waController.dispose();
    _porsiController.dispose();
    super.dispose();
  }

  /// Perbaikan BUG-01:
  /// Mencegah eksekusi ganda ketika tombol ditekan dua kali cepat dengan
  /// pemeriksaan guard `_sedangMenyimpan` dan penonaktifan tombol di UI.
  Future<void> _simpanPesanan() async {
    if (_sedangMenyimpan) return;

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _sedangMenyimpan = true;
      _pesanErrorSimulasi = null;
    });

    // Simulasi jeda pemrosesan transaksi
    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    final porsi = int.parse(_porsiController.text.trim());
    final hargaSatuan = _daftarHargaMenu[_varianDipilih] ?? 25000;
    final pesananBaru = ItemPesanan(
      id: _counterId++,
      namaPemesan: _namaController.text.trim(),
      nomorWhatsApp: _waController.text.trim(),
      varianMenu: _varianDipilih,
      jumlahPorsi: porsi,
      totalHarga: porsi * hargaSatuan,
    );

    setState(() {
      _daftarPesanan.add(pesananBaru);
      _sedangMenyimpan = false;
      _namaController.clear();
      _waController.clear();
      _porsiController.text = '1';
    });
  }

  /// Perbaikan BUG-02:
  /// Menghapus berdasarkan ID unik pesanan, bukan indeks tampilan yang berubah
  /// ketika daftar diurutkan ulang.
  void _hapusPesananBerdasarkanId(int idPesanan) {
    setState(() {
      _daftarPesanan.removeWhere((item) => item.id == idPesanan);
    });
  }

  void _simulasikanGagalServer() {
    setState(() {
      _pesanErrorSimulasi =
          'Gagal terhubung ke server dapur. Silakan periksa koneksi dan tekan Simpan kembali.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final daftarTampil = _urutanTerbaruDiAtas
        ? _daftarPesanan.reversed.toList()
        : List<ItemPesanan>.from(_daftarPesanan);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bug_report_outlined, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai — Uji & Perbaikan',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Input 1: Nama Pemesan
            TextFormField(
              key: const Key('field_nama_pemesan'),
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemesan',
                hintText: 'Contoh: Nabila Putri',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: PesananValidator.validasiNamaPemesan,
            ),
            const SizedBox(height: 12),

            // Input 2: Nomor WhatsApp
            TextFormField(
              key: const Key('field_nomor_wa'),
              controller: _waController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Nomor WhatsApp',
                hintText: 'Contoh: 081234567890',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone_android_outlined),
              ),
              validator: PesananValidator.validasiNomorWhatsApp,
            ),
            const SizedBox(height: 12),

            // Input 3: Pilihan Varian Menu
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _daftarHargaMenu.keys.map((varian) {
                return ChoiceChip(
                  label: Text(varian),
                  selected: _varianDipilih == varian,
                  onSelected: _sedangMenyimpan
                      ? null
                      : (dipilih) {
                          if (dipilih) {
                            setState(() {
                              _varianDipilih = varian;
                            });
                          }
                        },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            // Input 4: Jumlah Porsi
            TextFormField(
              key: const Key('field_jumlah_porsi'),
              controller: _porsiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Porsi (1–50)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.ramen_dining_outlined),
              ),
              validator: PesananValidator.validasiJumlahPorsi,
            ),
            const SizedBox(height: 14),

            // Pesan Error Simulasi Jaringan/Server jika ada
            if (_pesanErrorSimulasi != null) ...[
              Container(
                key: const Key('box_error_server'),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: colorScheme.onErrorContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _pesanErrorSimulasi!,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onErrorContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Tombol Simpan (Dinonaktifkan saat _sedangMenyimpan == true)
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    key: const Key('button_simpan_pesanan'),
                    onPressed: _sedangMenyimpan ? null : _simpanPesanan,
                    icon: _sedangMenyimpan
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(
                      _sedangMenyimpan ? 'Menyimpan...' : 'Simpan Pesanan',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  key: const Key('button_simulasi_error'),
                  onPressed: _sedangMenyimpan ? null : _simulasikanGagalServer,
                  child: const Text('Uji Error'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Header Daftar Pesanan + Tombol Balik Urutan (Uji Regresi BUG-02)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Daftar Pesanan (${_daftarPesanan.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  key: const Key('button_balik_urutan'),
                  onPressed: _daftarPesanan.length < 2
                      ? null
                      : () {
                          setState(() {
                            _urutanTerbaruDiAtas = !_urutanTerbaruDiAtas;
                          });
                        },
                  icon: const Icon(Icons.swap_vert, size: 18),
                  label: Text(
                    _urutanTerbaruDiAtas ? 'Terbaru di Atas' : 'Terlama di Atas',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            if (daftarTampil.isEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(color: colorScheme.outlineVariant),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Belum ada pesanan masuk.',
                  textAlign: TextAlign.center,
                ),
              )
            else
              ...daftarTampil.map((pesanan) {
                return Card(
                  key: ValueKey('item_pesanan_${pesanan.id}'),
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('#${pesanan.id}'),
                    ),
                    title: Text(
                      '${pesanan.namaPemesan} (${pesanan.jumlahPorsi} porsi)',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${pesanan.varianMenu} • WA: ${pesanan.nomorWhatsApp} • Rp${pesanan.totalHarga}',
                    ),
                    trailing: IconButton(
                      key: ValueKey('hapus_pesanan_${pesanan.id}'),
                      tooltip: 'Hapus Pesanan #${pesanan.id}',
                      icon: Icon(
                        Icons.delete_outline,
                        color: colorScheme.error,
                      ),
                      onPressed: () =>
                          _hapusPesananBerdasarkanId(pesanan.id),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}