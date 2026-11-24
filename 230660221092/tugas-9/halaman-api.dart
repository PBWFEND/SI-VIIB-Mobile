import 'package:flutter/material.dart';
import 'service-api.dart';

void main() {
  runApp(const LabKitApiApp());
}

class LabKitApiApp extends StatelessWidget {
  const LabKitApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — REST API',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanApiPengajuan(),
    );
  }
}

// ============================================================================
// 1. HALAMAN DAFTAR PENGAJUAN (Menangani State Loading, Sukses, dan Error)
// ============================================================================
class HalamanApiPengajuan extends StatefulWidget {
  const HalamanApiPengajuan({super.key});

  @override
  State<HalamanApiPengajuan> createState() => _HalamanApiPengajuanState();
}

class _HalamanApiPengajuanState extends State<HalamanApiPengajuan> {
  bool _sedangMemuat = false;
  String? _pesanError;
  List<DataPengajuanApi> _daftarPengajuan = [];

  @override
  void initState() {
    super.initState();
    _muatDataApi();
  }

  /// Mengambil data daftar pengajuan melalui LabKitApiService (GET)
  Future<void> _muatDataApi() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await LabKitApiService.ambilDaftarPengajuan();
      if (!mounted) return;
      setState(() {
        _daftarPengajuan = hasil;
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

  /// Membuka halaman form untuk mengirim data baru ke server (POST)
  Future<void> _bukaFormPengajuan() async {
    final hasilPost = await Navigator.push<DataPengajuanApi>(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanFormPostApi(),
      ),
    );

    if (hasilPost != null) {
      setState(() {
        _daftarPengajuan.insert(0, hasilPost);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pengajuan "${hasilPost.namaAlat}" berhasil dikirim ke server.',
          ),
          behavior: SnackBarBehavior.floating,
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
        title: const Text('Pengajuan Alat Lab (REST API)'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            tooltip: 'Muat ulang data',
            onPressed: _sedangMemuat ? null : _muatDataApi,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _bangunKontenUtama(colorScheme, textTheme),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormPengajuan,
        icon: const Icon(Icons.cloud_upload_outlined),
        label: const Text('Ajukan via API'),
      ),
    );
  }

  Widget _bangunKontenUtama(ColorScheme colorScheme, TextTheme textTheme) {
    // 1. KONDISI LOADING
    if (_sedangMemuat) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Memuat daftar pengajuan dari server...'),
          ],
        ),
      );
    }

    // 2. KONDISI ERROR + TOMBOL COBA LAGI (RETRY)
    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.wifi_off_rounded,
                size: 64,
                color: colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Gagal Memuat Data',
                style: textTheme.titleLarge?.copyWith(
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
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _muatDataApi,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. KONDISI SUKSES (ListView.builder)
    if (_daftarPengajuan.isEmpty) {
      return const Center(
        child: Text('Belum ada data pengajuan di server.'),
      );
    }

    return RefreshIndicator(
      onRefresh: _muatDataApi,
      child: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: _daftarPengajuan.length,
        itemBuilder: (context, index) {
          final item = _daftarPengajuan[index];
          return Card(
            elevation: 1,
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Text(
                  '#${item.id}',
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              title: Text(
                item.namaAlat,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  item.keperluan,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              trailing: Chip(
                label: Text(
                  item.status,
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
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

// ============================================================================
// 2. HALAMAN FORM KIRIM PENGAJUAN BARU (HTTP POST)
// ============================================================================
class HalamanFormPostApi extends StatefulWidget {
  const HalamanFormPostApi({super.key});

  @override
  State<HalamanFormPostApi> createState() => _HalamanFormPostApiState();
}

class _HalamanFormPostApiState extends State<HalamanFormPostApi> {
  final _formKey = GlobalKey<FormState>();
  final _namaAlatController = TextEditingController();
  final _keperluanController = TextEditingController();

  bool _sedangMengirim = false;

  @override
  void dispose() {
    _namaAlatController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  Future<void> _kirimKeServer() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _sedangMengirim = true;
    });

    try {
      final dataBaru = DataPengajuanApi(
        id: 0,
        namaAlat: _namaAlatController.text.trim(),
        keperluan: _keperluanController.text.trim(),
        status: 'Menunggu',
      );

      final responServer = await LabKitApiService.kirimPengajuanBaru(dataBaru);

      if (!mounted) return;
      Navigator.pop(context, responServer);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMengirim = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kirim Pengajuan ke Server'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            TextFormField(
              controller: _namaAlatController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Nama Alat Laboratorium',
                hintText: 'Contoh: Laptop Dell XPS 13',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.devices),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama alat wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _keperluanController,
              enabled: !_sedangMengirim,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keperluan Peminjaman',
                hintText: 'Contoh: Praktikum Pemrograman Aplikasi Bergerak',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Keperluan peminjaman wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            // Tombol dinonaktifkan selama proses pengiriman berlangsung
            FilledButton.icon(
              onPressed: _sedangMengirim ? null : _kirimKeServer,
              icon: _sedangMengirim
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
              label: Text(
                _sedangMengirim ? 'Mengirim Data...' : 'Kirim Pengajuan',
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: _sedangMengirim ? null : () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}