// Bantuan: Gemini — implementasi model data DataPesananKopi dan CRUD lokal in-memory dengan setState serta konfirmasi AlertDialog
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';

void main() {
  runApp(const GenerasiCoffeeMvpApp());
}

// Alias agar test/widget_test.dart bawaan Flutter tidak memunculkan error
class MyApp extends GenerasiCoffeeMvpApp {
  const MyApp({super.key});
}

// ============================================================================
// 1. MODEL DATA: DataPesananKopi (diturunkan dari F-01 s.d. F-06 Tugas 4)
// ============================================================================
class DataPesananKopi {
  const DataPesananKopi({
    required this.id,
    required this.namaPemesan,
    required this.namaMenu,
    required this.varian,
    required this.jumlah,
    required this.status,
  });

  final String id;
  final String namaPemesan;
  final String namaMenu;
  final String varian;
  final int jumlah;
  final String status;

  @override
  String toString() =>
      'Pesanan #$id: $namaPemesan — ${jumlah}x $namaMenu ($varian) [$status]';
}

class GenerasiCoffeeMvpApp extends StatelessWidget {
  const GenerasiCoffeeMvpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — MVP Data Lokal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const LayarAntreanPesanan(),
    );
  }
}

// ============================================================================
// 2. LAYAR UTAMA (STATEFUL): Mengelola State List<DataPesananKopi> & CRUD
// ============================================================================
class LayarAntreanPesanan extends StatefulWidget {
  const LayarAntreanPesanan({super.key});

  @override
  State<LayarAntreanPesanan> createState() => _LayarAntreanPesananState();
}

class _LayarAntreanPesananState extends State<LayarAntreanPesanan> {
  // State daftar pesanan awal (in-memory List)
  final List<DataPesananKopi> _daftarPesanan = [
    const DataPesananKopi(
      id: 'ORD-001',
      namaPemesan: 'Dimas - Meja 04',
      namaMenu: 'Kopi Susu Gula Aren Generasi',
      varian: 'Ice • Less Sugar',
      jumlah: 2,
      status: 'Sedang Diracik',
    ),
    const DataPesananKopi(
      id: 'ORD-002',
      namaPemesan: 'Nisa - Take Away',
      namaMenu: 'Americano Arabica Gayo',
      varian: 'Hot • Normal',
      jumlah: 1,
      status: 'Menunggu Konfirmasi',
    ),
    const DataPesananKopi(
      id: 'ORD-003',
      namaPemesan: 'Raka - Meja 02',
      namaMenu: 'V60 Manual Brew Toraja',
      varian: 'Hot • No Sugar',
      jumlah: 1,
      status: 'Siap Diambil',
    ),
  ];

  // CREATE: Menambah pesanan baru dari hasil Form ke dalam state
  void _tambahPesanan(DataPesananKopi pesananBaru) {
    setState(() {
      _daftarPesanan.insert(0, pesananBaru);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan ${pesananBaru.jumlah}x "${pesananBaru.namaMenu}" berhasil ditambahkan.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // UPDATE: Memperbarui status pesanan berdasarkan id unik (penggantian objek)
  void _ubahStatusPesanan(String id, String statusBaru) {
    setState(() {
      final int index = _daftarPesanan.indexWhere((item) => item.id == id);
      if (index != -1) {
        final DataPesananKopi lama = _daftarPesanan[index];
        _daftarPesanan[index] = DataPesananKopi(
          id: lama.id,
          namaPemesan: lama.namaPemesan,
          namaMenu: lama.namaMenu,
          varian: lama.varian,
          jumlah: lama.jumlah,
          status: statusBaru,
        );
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status pesanan diubah menjadi "$statusBaru".'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // DELETE: Menghapus pesanan berdasarkan id unik setelah konfirmasi AlertDialog
  Future<void> _konfirmasiHapus(DataPesananKopi pesanan) async {
    final bool? yakin = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Pesanan?'),
          content: Text(
            'Pesanan ${pesanan.jumlah}x "${pesanan.namaMenu}" atas nama ${pesanan.namaPemesan} akan dihapus dari daftar.',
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
        );
      },
    );

    if (yakin == true && mounted) {
      setState(() {
        _daftarPesanan.removeWhere((item) => item.id == pesanan.id);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Pesanan "${pesanan.namaMenu}" telah dihapus.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Membuka halaman form tambah pesanan dan menunggu data kembalian
  Future<void> _bukaFormTambahPesanan() async {
    final DataPesananKopi? hasilForm = await Navigator.push<DataPesananKopi>(
      context,
      MaterialPageRoute<DataPesananKopi>(
        builder: (context) => const LayarFormTambahPesanan(),
      ),
    );

    if (hasilForm != null) {
      _tambahPesanan(hasilForm);
    }
  }

  // Helper penentuan status berikutnya saat tombol Update ditekan
  String _statusBerikutnya(String statusSaatIni) {
    if (statusSaatIni == 'Menunggu Konfirmasi') {
      return 'Sedang Diracik';
    }
    if (statusSaatIni == 'Sedang Diracik') {
      return 'Siap Diambil';
    }
    return 'Menunggu Konfirmasi';
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee — Antrean & Pesanan'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: skemaWarna.secondaryContainer,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.receipt_long_rounded,
                      size: 32,
                      color: skemaWarna.onSecondaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Antrean Aktif: ${_daftarPesanan.length} Pesanan',
                            style: gayaTeks.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: skemaWarna.onSecondaryContainer,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Gunakan tombol Ubah Status untuk memperbarui progres racikan atau ikon tong sampah untuk menghapus.',
                            style: gayaTeks.bodySmall?.copyWith(
                              color: skemaWarna.onSecondaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Daftar Pesanan Pelanggan',
              style: gayaTeks.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // READ: Menampilkan daftar dari state _daftarPesanan menggunakan ListView.builder
            Expanded(
              child: _daftarPesanan.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.local_cafe_outlined,
                            size: 60,
                            color: skemaWarna.outline,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada pesanan dalam antrean',
                            style: gayaTeks.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tekan tombol + Buat Pesanan untuk menambahkan data baru.',
                            style: gayaTeks.bodySmall?.copyWith(
                              color: skemaWarna.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _daftarPesanan.length,
                      itemBuilder: (context, index) {
                        final DataPesananKopi pesanan = _daftarPesanan[index];
                        final bool isSiap = pesanan.status == 'Siap Diambil';
                        final bool isDiracik =
                            pesanan.status == 'Sedang Diracik';

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(14.0),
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
                                            '${pesanan.jumlah}x ${pesanan.namaMenu}',
                                            style: gayaTeks.titleSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Pemesan: ${pesanan.namaPemesan}',
                                            style: gayaTeks.bodySmall,
                                          ),
                                          Text(
                                            'Varian: ${pesanan.varian}',
                                            style: gayaTeks.bodySmall?.copyWith(
                                              color:
                                                  skemaWarna.onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Chip(
                                      label: Text(
                                        pesanan.status,
                                        style: gayaTeks.labelSmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: isSiap
                                              ? skemaWarna.onPrimaryContainer
                                              : isDiracik
                                              ? skemaWarna.onTertiaryContainer
                                              : skemaWarna.onSurfaceVariant,
                                        ),
                                      ),
                                      backgroundColor: isSiap
                                          ? skemaWarna.primaryContainer
                                          : isDiracik
                                          ? skemaWarna.tertiaryContainer
                                          : skemaWarna.surfaceContainerHighest,
                                      side: BorderSide.none,
                                    ),
                                  ],
                                ),
                                const Divider(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        final String statusSelanjutnya =
                                            _statusBerikutnya(pesanan.status);
                                        _ubahStatusPesanan(
                                          pesanan.id,
                                          statusSelanjutnya,
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.sync_rounded,
                                        size: 18,
                                      ),
                                      label: const Text('Ubah Status'),
                                    ),
                                    IconButton(
                                      tooltip: 'Hapus Pesanan',
                                      onPressed: () =>
                                          _konfirmasiHapus(pesanan),
                                      icon: Icon(
                                        Icons.delete_outline_rounded,
                                        color: skemaWarna.error,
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
        icon: const Icon(Icons.add_rounded),
        label: const Text('Buat Pesanan'),
      ),
    );
  }
}

// ============================================================================
// 3. LAYAR FORM TAMBAH PESANAN: Mengirim Objek DataPesananKopi Baru
// ============================================================================
class LayarFormTambahPesanan extends StatefulWidget {
  const LayarFormTambahPesanan({super.key});

  @override
  State<LayarFormTambahPesanan> createState() => _LayarFormTambahPesananState();
}

class _LayarFormTambahPesananState extends State<LayarFormTambahPesanan> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _namaPemesanController = TextEditingController();
  final TextEditingController _namaMenuController = TextEditingController();
  final TextEditingController _varianController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController(
    text: '1',
  );

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _namaMenuController.dispose();
    _varianController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  void _simpanData() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final DataPesananKopi pesananBaru = DataPesananKopi(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      namaPemesan: _namaPemesanController.text.trim(),
      namaMenu: _namaMenuController.text.trim(),
      varian: _varianController.text.trim(),
      jumlah: int.parse(_jumlahController.text.trim()),
      status: 'Menunggu Konfirmasi',
    );

    Navigator.pop(context, pesananBaru);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pesanan Baru'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaPemesanController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pelanggan / Nomor Meja',
                  hintText: 'Contoh: Budi - Meja 07',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama pelanggan atau nomor meja wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _namaMenuController,
                decoration: const InputDecoration(
                  labelText: 'Nama Menu Kopi / Minuman',
                  hintText: 'Contoh: Caramel Macchiato Ice',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.local_cafe_outlined),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama menu wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _varianController,
                decoration: const InputDecoration(
                  labelText: 'Varian Suhu & Tingkat Gula',
                  hintText: 'Contoh: Ice • Less Sugar',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.tune_rounded),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Varian suhu dan tingkat gula wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _jumlahController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Jumlah Pesanan (Cup)',
                  hintText: 'Minimal 1',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.format_list_numbered_rounded),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Jumlah pesanan wajib diisi.';
                  }
                  final int? angka = int.tryParse(value.trim());
                  if (angka == null || angka <= 0) {
                    return 'Jumlah pesanan harus berupa angka minimal 1.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _simpanData,
                icon: const Icon(Icons.save_rounded),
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
      ),
    );
  }
}