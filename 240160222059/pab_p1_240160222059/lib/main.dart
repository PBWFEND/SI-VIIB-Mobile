// Bantuan: Gemini — implementasi antarmuka 3 state (Loading, Sukses, Error + Retry) dan Form POST REST API Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'service-api.dart';

void main() {
  runApp(const GenerasiCoffeeApiApp());
}

// Alias agar test/widget_test.dart bawaan Flutter tidak memunculkan error
class MyApp extends GenerasiCoffeeApiApp {
  const MyApp({super.key});
}

class GenerasiCoffeeApiApp extends StatelessWidget {
  const GenerasiCoffeeApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — Integrasi REST API',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const HalamanAntreanApi(),
    );
  }
}

class HalamanAntreanApi extends StatefulWidget {
  const HalamanAntreanApi({super.key});

  @override
  State<HalamanAntreanApi> createState() => _HalamanAntreanApiState();
}

class _HalamanAntreanApiState extends State<HalamanAntreanApi> {
  bool _sedangMemuat = false;
  String? _pesanError;
  List<DataPesananApi> _daftarPesanan = [];

  @override
  void initState() {
    super.initState();
    _muatDataDariApi();
  }

  /// Memanggil HTTP GET dari lapisan service dan mengelola 3 state tampilan
  Future<void> _muatDataDariApi() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final List<DataPesananApi> hasil =
          await GenerasiCoffeeApiService.ambilDaftarPesanan();
      if (!mounted) return;
      setState(() {
        _daftarPesanan = hasil;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  /// Membuka dialog form sederhana untuk mengirim data baru via HTTP POST
  Future<void> _tampilkanFormKirimPesanan() async {
    final DataPesananApi? pesananTerkirim =
        await showModalBottomSheet<DataPesananApi>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext sheetContext) {
        return const _FormKirimPesananSheet();
      },
    );

    if (pesananTerkirim != null && mounted) {
      setState(() {
        _daftarPesanan.insert(0, pesananTerkirim);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pesanan "${pesananTerkirim.namaPemesan}" berhasil dikirim ke API (HTTP 201).',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee — REST API'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
        actions: [
          IconButton(
            tooltip: 'Muat Ulang dari Server',
            onPressed: _sedangMemuat ? null : _muatDataDariApi,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _bangunKontenUtama(skemaWarna),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tampilkanFormKirimPesanan,
        icon: const Icon(Icons.cloud_upload_outlined),
        label: const Text('Kirim Pesanan (POST)'),
      ),
    );
  }

  Widget _bangunKontenUtama(ColorScheme skemaWarna) {
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    // 1. STATE LOADING: Menampilkan indikator pemrosesan jaringan
    if (_sedangMemuat) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Memuat data antrean dari server REST API...',
              style: gayaTeks.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Mohon tunggu sebentar',
              style: gayaTeks.bodySmall?.copyWith(
                color: skemaWarna.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    // 2. STATE ERROR: Menampilkan pesan error informatif + tombol Coba Lagi
    if (_pesanError != null) {
      return Center(
        child: Card(
          color: skemaWarna.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: 52,
                  color: skemaWarna.onErrorContainer,
                ),
                const SizedBox(height: 12),
                Text(
                  'Gagal Memuat Data API',
                  style: gayaTeks.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: skemaWarna.onErrorContainer,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _pesanError!,
                  textAlign: TextAlign.center,
                  style: gayaTeks.bodyMedium?.copyWith(
                    color: skemaWarna.onErrorContainer,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _muatDataDariApi,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // 3. STATE DATA KOSONG
    if (_daftarPesanan.isEmpty) {
      return const Center(
        child: Text('Belum ada data pesanan dari server.'),
      );
    }

    // 4. STATE SUKSES: Menampilkan daftar hasil GET dengan ListView.builder
    return Column(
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
                  Icons.cloud_done_rounded,
                  color: skemaWarna.onSecondaryContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Terhubung ke REST API • ${_daftarPesanan.length} antrean dimuat',
                    style: gayaTeks.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: skemaWarna.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _muatDataDariApi,
            child: ListView.builder(
              itemCount: _daftarPesanan.length,
              itemBuilder: (context, index) {
                final DataPesananApi item = _daftarPesanan[index];
                final bool isSiap = item.status == 'Siap Diambil';

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: skemaWarna.primaryContainer,
                      child: Icon(
                        Icons.local_cafe_rounded,
                        color: skemaWarna.primary,
                      ),
                    ),
                    title: Text(
                      item.namaPemesan,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: gayaTeks.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        item.detailPesanan,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    trailing: Chip(
                      label: Text(
                        item.status,
                        style: gayaTeks.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isSiap
                              ? skemaWarna.onPrimaryContainer
                              : skemaWarna.onTertiaryContainer,
                        ),
                      ),
                      backgroundColor: isSiap
                          ? skemaWarna.primaryContainer
                          : skemaWarna.tertiaryContainer,
                      side: BorderSide.none,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// FORM KIRIM PESANAN BARU (HTTP POST) DENGAN PENONAKTIFAN TOMBOL SAAT LOADING
// ============================================================================
class _FormKirimPesananSheet extends StatefulWidget {
  const _FormKirimPesananSheet();

  @override
  State<_FormKirimPesananSheet> createState() => _FormKirimPesananSheetState();
}

class _FormKirimPesananSheetState extends State<_FormKirimPesananSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _detailController = TextEditingController();

  bool _sedangMengirim = false;

  @override
  void dispose() {
    _namaController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  Future<void> _prosesKirimPost() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _sedangMengirim = true;
    });

    try {
      final DataPesananApi hasil =
          await GenerasiCoffeeApiService.kirimPesananBaru(
        namaPemesan: _namaController.text.trim(),
        detailPesanan: _detailController.text.trim(),
      );

      if (!mounted) return;
      Navigator.pop(context, hasil);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMengirim = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets paddingBawah = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: paddingBawah.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Kirim Pesanan Baru ke API (POST)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _namaController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Nama Pelanggan / Meja',
                hintText: 'Contoh: Gilang - Meja 05',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama pelanggan wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _detailController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Rincian Menu & Varian',
                hintText: 'Contoh: 2x Kopi Susu Gula Aren (Ice, Less Sugar)',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Rincian menu wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 18),
            // Tombol kirim dinonaktifkan selama proses HTTP POST berjalan
            FilledButton.icon(
              onPressed: _sedangMengirim ? null : _prosesKirimPost,
              icon: _sedangMengirim
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send_rounded),
              label: Text(
                _sedangMengirim ? 'Mengirim ke Server...' : 'Kirim Pesanan',
              ),
            ),
          ],
        ),
      ),
    );
  }
}