// Tugas 9 — Integrasi REST API (Antarmuka Pengguna & State Jaringan)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

import 'package:flutter/material.dart';
import 'service-api.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — REST API',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HalamanDaftarPesananApi(),
    );
  }
}

/// Halaman utama yang mengonsumsi GET dan POST REST API serta menangani 3 state UI.
class HalamanDaftarPesananApi extends StatefulWidget {
  const HalamanDaftarPesananApi({super.key});

  @override
  State<HalamanDaftarPesananApi> createState() =>
      _HalamanDaftarPesananApiState();
}

class _HalamanDaftarPesananApiState extends State<HalamanDaftarPesananApi> {
  bool _sedangMemuat = false;
  String? _pesanError;
  List<DataPesananApi> _daftarPesanan = [];

  @override
  void initState() {
    super.initState();
    _muatDataPesanan();
  }

  /// Memanggil GET dari KumoMentaiApiService dan memperbarui state loading/sukses/error.
  Future<void> _muatDataPesanan() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await KumoMentaiApiService.ambilDaftarPesanan();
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

  /// Membuka halaman form pengiriman pesanan baru via HTTP POST.
  Future<void> _bukaFormKirimPesanan() async {
    final pesananTerkirim = await Navigator.push<DataPesananApi>(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanFormPesananApi(),
      ),
    );

    if (!mounted) return;
    if (pesananTerkirim != null) {
      setState(() {
        _daftarPesanan.insert(0, pesananTerkirim);
        _pesanError = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pesanan #${pesananTerkirim.id} (${pesananTerkirim.namaMenu}) berhasil dikirim ke server.',
          ),
        ),
      );
    }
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
            Icon(Icons.cloud_sync_outlined, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai — REST API',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _sedangMemuat ? null : _muatDataPesanan,
            tooltip: 'Muat Ulang Data API',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sinkronisasi Antrean Pesanan Server (GET & POST)',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Data pesanan diambil secara asynchronous dari REST API JSONPlaceholder dan dapat ditambahkan melalui form POST.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(child: _bangunKontenUtama(colorScheme, textTheme)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormKirimPesanan,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        icon: const Icon(Icons.send_outlined),
        label: const Text('Kirim Pesanan (POST)'),
      ),
    );
  }

  /// Menangani tiga kondisi antarmuka: Loading, Error (+ Coba Lagi), dan Sukses.
  Widget _bangunKontenUtama(ColorScheme colorScheme, TextTheme textTheme) {
    // 1. Kondisi Loading
    if (_sedangMemuat) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Memuat daftar pesanan dari server...',
              style: textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Menghubungi endpoint REST API (GET /posts)',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    // 2. Kondisi Error + Tombol Coba Lagi (Retry)
    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_outlined,
                size: 56,
                color: colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(
                'Gagal Memuat Data API',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.error,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _pesanError!,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _muatDataPesanan,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // Kondisi Data Kosong
    if (_daftarPesanan.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 52,
              color: colorScheme.outline,
            ),
            const SizedBox(height: 8),
            const Text('Belum ada data pesanan dari server.'),
          ],
        ),
      );
    }

    // 3. Kondisi Sukses — Menampilkan daftar data dengan ListView.builder
    return RefreshIndicator(
      onRefresh: _muatDataPesanan,
      child: ListView.builder(
        itemCount: _daftarPesanan.length,
        itemBuilder: (context, index) {
          final pesanan = _daftarPesanan[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
                child: Text('#${pesanan.id}'),
              ),
              title: Text(
                pesanan.namaMenu,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${pesanan.namaPemesan} • ${pesanan.jumlahPorsi} porsi (Rp${pesanan.totalHarga})',
                      style: textTheme.bodySmall,
                    ),
                    Text(
                      'Varian: ${pesanan.varianSausPedas}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  pesanan.statusPesanan,
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onTertiaryContainer,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Halaman Form untuk mengirim pesanan baru via HTTP POST.
class HalamanFormPesananApi extends StatefulWidget {
  const HalamanFormPesananApi({super.key});

  @override
  State<HalamanFormPesananApi> createState() => _HalamanFormPesananApiState();
}

class _HalamanFormPesananApiState extends State<HalamanFormPesananApi> {
  final _formKey = GlobalKey<FormState>();

  final _namaPemesanController = TextEditingController();
  final _namaMenuController = TextEditingController();
  final _varianSausPedasController = TextEditingController();
  final _jumlahPorsiController = TextEditingController(text: '1');

  bool _sedangMengirim = false;

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _namaMenuController.dispose();
    _varianSausPedasController.dispose();
    _jumlahPorsiController.dispose();
    super.dispose();
  }

  /// Mengirim data form ke endpoint POST dan menonaktifkan tombol saat request berjalan.
  Future<void> _kirimPesananKeApi() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _sedangMengirim = true;
    });

    final porsi = int.parse(_jumlahPorsiController.text.trim());
    final payloadBaru = DataPesananApi(
      id: 0,
      namaPemesan: _namaPemesanController.text.trim(),
      namaMenu: _namaMenuController.text.trim(),
      varianSausPedas: _varianSausPedasController.text.trim(),
      jumlahPorsi: porsi,
      totalHarga: porsi * 25000,
      statusPesanan: 'Menunggu Konfirmasi',
    );

    try {
      final hasilServer =
          await KumoMentaiApiService.kirimPesananBaru(payloadBaru);
      if (!mounted) return;
      Navigator.pop(context, hasilServer);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMengirim = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).colorScheme.error,
          content: Text(e.toString().replaceFirst('Exception: ', '')),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: const Text('Kirim Pesanan ke API'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Form Pengiriman Pesanan (HTTP POST)',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Data akan dikirim dalam format JSON ke endpoint POST /posts.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaPemesanController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Nama Pemesan',
                hintText: 'Contoh: Aisyah Triwulandari',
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
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Menu Dimsum Mentai',
                hintText: 'Contoh: Dimsum Udang Mentai Torch (6 pcs)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.ramen_dining_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Menu dimsum mentai wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _varianSausPedasController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Varian Saus & Level Pedas',
                hintText: 'Contoh: Mentai Extra Spicy, Level 2',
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
              enabled: !_sedangMengirim,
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
            const SizedBox(height: 20),
            // Tombol kirim dinonaktifkan selama _sedangMengirim == true
            FilledButton.icon(
              onPressed: _sedangMengirim ? null : _kirimPesananKeApi,
              icon: _sedangMengirim
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_upload_outlined),
              label: Text(
                _sedangMengirim ? 'Mengirim ke Server...' : 'Kirim Pesanan',
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _sedangMengirim ? null : () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}