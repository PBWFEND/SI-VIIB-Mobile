// Tugas 7 — MVP Awal dengan Data Lokal (Pemrograman Aplikasi Bergerak)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Model data pesanan dimsum mentai (diturunkan dari kebutuhan F-01 s.d. F-05).
class DataPesananMentai {
  const DataPesananMentai({
    required this.id,
    required this.namaPemesan,
    required this.namaMenu,
    required this.varianSausPedas,
    required this.jumlahPorsi,
    required this.hargaSatuan,
    required this.totalHarga,
    required this.metodeDanAlamat,
    required this.statusPesanan,
  });

  final String id;
  final String namaPemesan;
  final String namaMenu;
  final String varianSausPedas;
  final int jumlahPorsi;
  final int hargaSatuan;
  final int totalHarga;
  final String metodeDanAlamat;
  final String statusPesanan;

  @override
  String toString() =>
      'Pesanan #$id: $namaMenu ($jumlahPorsi porsi) - $namaPemesan [$statusPesanan]';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — Data Lokal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanDaftarPesanan(),
        '/tambah-pesanan': (context) => const HalamanFormPesanan(),
      },
    );
  }
}

/// Layar utama berbasis StatefulWidget yang mengelola state daftar pesanan (CRUD).
class HalamanDaftarPesanan extends StatefulWidget {
  const HalamanDaftarPesanan({super.key});

  @override
  State<HalamanDaftarPesanan> createState() => _HalamanDaftarPesananState();
}

class _HalamanDaftarPesananState extends State<HalamanDaftarPesanan> {
  static const List<String> _pilihanStatus = [
    'Menunggu Konfirmasi',
    'Dikukus & Di-torch',
    'Siap Diambil / Diantar',
    'Selesai',
  ];

  // State in-memory daftar pesanan dimsum mentai
  final List<DataPesananMentai> _daftarPesanan = [
    const DataPesananMentai(
      id: '1001',
      namaPemesan: 'Nabila Putri',
      namaMenu: 'Dimsum Ayam Mentai Original (6 pcs)',
      varianSausPedas: 'Mentai Original, Pedas Level 1',
      jumlahPorsi: 2,
      hargaSatuan: 25000,
      totalHarga: 50000,
      metodeDanAlamat: 'Ambil di tempat (12.15 WIB)',
      statusPesanan: 'Menunggu Konfirmasi',
    ),
    const DataPesananMentai(
      id: '1002',
      namaPemesan: 'Dimas Pratama',
      namaMenu: 'Dimsum Mozzarella Mentai Melt (6 pcs)',
      varianSausPedas: 'Mentai Extra Spicy, Pedas Level 3',
      jumlahPorsi: 1,
      hargaSatuan: 25000,
      totalHarga: 25000,
      metodeDanAlamat: 'Antar ke Kost Melati No. 14',
      statusPesanan: 'Dikukus & Di-torch',
    ),
  ];

  // CREATE: membuka form tambah pesanan dan menyimpan hasil valid ke state
  Future<void> _bukaFormTambahPesanan() async {
    final hasil = await Navigator.pushNamed(context, '/tambah-pesanan');
    if (!mounted) return;
    if (hasil is DataPesananMentai) {
      setState(() {
        _daftarPesanan.add(hasil);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pesanan ${hasil.jumlahPorsi} porsi "${hasil.namaMenu}" berhasil ditambahkan.',
          ),
        ),
      );
    }
  }

  // UPDATE: mengganti objek pesanan berdasarkan id unik menggunakan indexWhere
  void _ubahStatusPesanan(String id, String statusBaru) {
    setState(() {
      final index = _daftarPesanan.indexWhere((p) => p.id == id);
      if (index != -1) {
        final lama = _daftarPesanan[index];
        _daftarPesanan[index] = DataPesananMentai(
          id: lama.id,
          namaPemesan: lama.namaPemesan,
          namaMenu: lama.namaMenu,
          varianSausPedas: lama.varianSausPedas,
          jumlahPorsi: lama.jumlahPorsi,
          hargaSatuan: lama.hargaSatuan,
          totalHarga: lama.totalHarga,
          metodeDanAlamat: lama.metodeDanAlamat,
          statusPesanan: statusBaru,
        );
      }
    });
  }

  Future<void> _tampilkanDialogUbahStatus(DataPesananMentai pesanan) async {
    final statusTerpilih = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text('Ubah Status — ${pesanan.namaPemesan}'),
        children: _pilihanStatus.map((status) {
          return SimpleDialogOption(
            onPressed: () => Navigator.pop(dialogContext, status),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(
                    status == pesanan.statusPesanan
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(status)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );

    if (!mounted) return;
    if (statusTerpilih != null && statusTerpilih != pesanan.statusPesanan) {
      _ubahStatusPesanan(pesanan.id, statusTerpilih);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Status pesanan ${pesanan.namaPemesan} diubah menjadi "$statusTerpilih".',
          ),
        ),
      );
    }
  }

  // DELETE: menghapus data berdasarkan id setelah konfirmasi AlertDialog
  void _hapusPesanan(String id) {
    setState(() {
      _daftarPesanan.removeWhere((p) => p.id == id);
    });
  }

  Future<void> _konfirmasiHapus(DataPesananMentai pesanan) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Pesanan?'),
        content: Text(
          'Pesanan "${pesanan.namaMenu}" (${pesanan.jumlahPorsi} porsi) atas nama ${pesanan.namaPemesan} akan dihapus dari daftar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    if (yakin == true) {
      _hapusPesanan(pesanan.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Pesanan atas nama ${pesanan.namaPemesan} telah dihapus.'),
        ),
      );
    }
  }

  Color _warnaLatarStatus(ColorScheme colorScheme, String status) {
    if (status == 'Selesai') {
      return colorScheme.tertiaryContainer;
    }
    if (status == 'Siap Diambil / Diantar') {
      return colorScheme.primaryContainer;
    }
    if (status == 'Dikukus & Di-torch') {
      return colorScheme.secondaryContainer;
    }
    return colorScheme.surfaceContainerHighest;
  }

  Color _warnaTeksStatus(ColorScheme colorScheme, String status) {
    if (status == 'Selesai') {
      return colorScheme.onTertiaryContainer;
    }
    if (status == 'Siap Diambil / Diantar') {
      return colorScheme.onPrimaryContainer;
    }
    if (status == 'Dikukus & Di-torch') {
      return colorScheme.onSecondaryContainer;
    }
    return colorScheme.onSurfaceVariant;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restaurant_menu, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai — Pesanan',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ringkasan status antrean pesanan
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daftar Pesanan Dimsum Mentai (CRUD Lokal)',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Kelola pesanan masuk: tambah pesanan baru, perbarui status produksi dapur, atau hapus pesanan.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Antrean Pesanan (F-03, F-04, F-05)',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${_daftarPesanan.length} pesanan',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // READ: ListView.builder membaca state _daftarPesanan atau keadaan kosong
            Expanded(
              child: _daftarPesanan.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.receipt_long_outlined,
                            size: 56,
                            color: colorScheme.outline,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada data pesanan dimsum mentai.',
                            style: textTheme.titleSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tekan tombol Tambah Pesanan untuk mencatat pesanan baru.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.outline,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _daftarPesanan.length,
                      itemBuilder: (context, index) {
                        final pesanan = _daftarPesanan[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${pesanan.namaPemesan} • ${pesanan.jumlahPorsi} porsi',
                                            style: textTheme.titleSmall
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            pesanan.namaMenu,
                                            style: textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _warnaLatarStatus(
                                          colorScheme,
                                          pesanan.statusPesanan,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        pesanan.statusPesanan,
                                        style: textTheme.labelSmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: _warnaTeksStatus(
                                            colorScheme,
                                            pesanan.statusPesanan,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Varian: ${pesanan.varianSausPedas}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  'Pengambilan: ${pesanan.metodeDanAlamat}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Total: Rp${pesanan.totalHarga} (Rp${pesanan.hargaSatuan}/porsi)',
                                  style: textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.primary,
                                  ),
                                ),
                                const Divider(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    OutlinedButton.icon(
                                      onPressed: () =>
                                          _tampilkanDialogUbahStatus(pesanan),
                                      icon: const Icon(Icons.sync_alt, size: 18),
                                      label: const Text('Ubah Status'),
                                    ),
                                    const SizedBox(width: 8),
                                    IconButton.outlined(
                                      onPressed: () =>
                                          _konfirmasiHapus(pesanan),
                                      tooltip: 'Hapus Pesanan',
                                      icon: Icon(
                                        Icons.delete_outline,
                                        color: colorScheme.error,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormTambahPesanan,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Tambah Pesanan'),
      ),
    );
  }
}

/// Layar Form untuk membuat entitas DataPesananMentai baru (Create).
class HalamanFormPesanan extends StatefulWidget {
  const HalamanFormPesanan({super.key});

  @override
  State<HalamanFormPesanan> createState() => _HalamanFormPesananState();
}

class _HalamanFormPesananState extends State<HalamanFormPesanan> {
  final _formKey = GlobalKey<FormState>();

  final _namaPemesanController = TextEditingController();
  final _namaMenuController = TextEditingController();
  final _varianSausPedasController = TextEditingController();
  final _jumlahPorsiController = TextEditingController(text: '1');
  final _metodeAlamatController = TextEditingController();

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _namaMenuController.dispose();
    _varianSausPedasController.dispose();
    _jumlahPorsiController.dispose();
    _metodeAlamatController.dispose();
    super.dispose();
  }

  void _simpanPesanan() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final porsi = int.parse(_jumlahPorsiController.text.trim());
    const hargaSatuan = 25000;

    final pesananBaru = DataPesananMentai(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      namaPemesan: _namaPemesanController.text.trim(),
      namaMenu: _namaMenuController.text.trim(),
      varianSausPedas: _varianSausPedasController.text.trim(),
      jumlahPorsi: porsi,
      hargaSatuan: hargaSatuan,
      totalHarga: porsi * hargaSatuan,
      metodeDanAlamat: _metodeAlamatController.text.trim(),
      statusPesanan: 'Menunggu Konfirmasi',
    );

    Navigator.pop(context, pesananBaru);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: const Text('Tambah Pesanan Baru'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Input Data Pesanan (Create — F-02, F-03)',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Harga satuan Rp25.000/porsi akan dihitung otomatis menjadi total harga saat disimpan.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaPemesanController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemesan',
                hintText: 'Contoh: Rina Maharani',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama pemesan wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _namaMenuController,
              decoration: const InputDecoration(
                labelText: 'Menu Dimsum Mentai',
                hintText: 'Contoh: Dimsum Udang Mentai Torch (6 pcs)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.ramen_dining_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama menu dimsum mentai wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _varianSausPedasController,
              decoration: const InputDecoration(
                labelText: 'Varian Saus & Level Pedas',
                hintText: 'Contoh: Mentai Creamy, Pedas Level 2',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.local_fire_department_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Varian saus dan level pedas wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _jumlahPorsiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Porsi',
                hintText: 'Minimal 1 porsi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.format_list_numbered),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Jumlah porsi wajib diisi.';
                }
                final angka = int.tryParse(value.trim());
                if (angka == null || angka <= 0) {
                  return 'Jumlah porsi harus berupa angka lebih dari 0.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _metodeAlamatController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Metode Pengambilan / Alamat Antar',
                hintText: 'Contoh: Ambil di tempat / Antar ke Jl. Kartini No. 8',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Metode pengambilan atau alamat antar wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _simpanPesanan,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Simpan Pesanan'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}