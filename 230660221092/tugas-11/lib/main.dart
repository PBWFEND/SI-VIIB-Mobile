import 'package:flutter/material.dart';
import 'services/lampiran_foto_service.dart';

void main() {
  runApp(const LabKitFiturPerangkatApp());
}

class LabKitFiturPerangkatApp extends StatelessWidget {
  const LabKitFiturPerangkatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — Lampiran Foto Alat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanLampiranFotoAlat(),
    );
  }
}

class HalamanLampiranFotoAlat extends StatefulWidget {
  const HalamanLampiranFotoAlat({super.key});

  @override
  State<HalamanLampiranFotoAlat> createState() =>
      _HalamanLampiranFotoAlatState();
}

class _HalamanLampiranFotoAlatState extends State<HalamanLampiranFotoAlat> {
  final _formKey = GlobalKey<FormState>();
  final _namaAlatController = TextEditingController(text: 'Laptop Dell XPS 13');
  final _keperluanController =
      TextEditingController(text: 'Praktikum Pemrograman Aplikasi Bergerak');

  final LampiranFotoService _fotoService = LampiranFotoService();

  bool _sedangMemprosesFoto = false;
  bool _terakhirDariKamera = false;
  HasilLampiranFoto? _fotoTerpilih;
  String? _pesanPermissionDitolak;
  String? _pesanError;
  bool _pengajuanTerkirim = false;

  @override
  void dispose() {
    _namaAlatController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  Future<void> _prosesAmbilFoto({required bool dariKamera}) async {
    setState(() {
      _sedangMemprosesFoto = true;
      _terakhirDariKamera = dariKamera;
      _pesanPermissionDitolak = null;
      _pesanError = null;
    });

    try {
      final hasil = await _fotoService.pilihFoto(dariKamera: dariKamera);
      if (!mounted) return;

      if (hasil == null) {
        // Pengguna membatalkan aksi: pertahankan _fotoTerpilih sebelumnya
        setState(() {
          _sedangMemprosesFoto = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Pemilihan foto dibatalkan. Kondisi sebelumnya tetap dipertahankan.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      setState(() {
        _fotoTerpilih = hasil;
        _sedangMemprosesFoto = false;
      });
    } on PermissionDitolakException catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanPermissionDitolak = e.pesan;
        _sedangMemprosesFoto = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemprosesFoto = false;
      });
    }
  }

  void _hapusLampiran() {
    setState(() {
      _fotoTerpilih = null;
      _pesanPermissionDitolak = null;
      _pesanError = null;
    });
  }

  void _kirimPengajuan() {
    if (!_formKey.currentState!.validate()) return;

    if (_fotoTerpilih == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Lampirkan foto kondisi fisik alat terlebih dahulu sebelum mengirim.',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _pengajuanTerkirim = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pengajuan "${_namaAlatController.text.trim()}" beserta foto "${_fotoTerpilih!.namaFile}" berhasil disimpan.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bukti Kondisi Alat Lab'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Text(
              'Formulir Peminjaman & Dokumentasi Kondisi Alat',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Unggah foto kondisi fisik alat sebelum digunakan sebagai bukti serah terima.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaAlatController,
              decoration: const InputDecoration(
                labelText: 'Nama Alat Laboratorium',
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
            const SizedBox(height: 14),
            TextFormField(
              controller: _keperluanController,
              decoration: const InputDecoration(
                labelText: 'Keperluan Praktikum',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Keperluan wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Lampiran Foto Kondisi Alat',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: _sedangMemprosesFoto
                        ? null
                        : () => _prosesAmbilFoto(dariKamera: true),
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: const Text('Ambil Kamera'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: _sedangMemprosesFoto
                        ? null
                        : () => _prosesAmbilFoto(dariKamera: false),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text('Pilih Galeri'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _bangunAreaStatusFoto(colorScheme, textTheme),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _sedangMemprosesFoto ? null : _kirimPengajuan,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Simpan Pengajuan & Lampiran'),
            ),
            if (_pengajuanTerkirim) ...[
              const SizedBox(height: 12),
              Card(
                color: colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.verified,
                        color: colorScheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Bukti kondisi alat telah terlampir pada pengajuan peminjaman.',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _bangunAreaStatusFoto(ColorScheme colorScheme, TextTheme textTheme) {
    // 1. State Loading saat kamera atau galeri sedang memproses gambar
    if (_sedangMemprosesFoto) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text('Memproses foto dari perangkat...'),
            ],
          ),
        ),
      );
    }

    // 2. State Permission Ditolak
    if (_pesanPermissionDitolak != null) {
      return Card(
        color: colorScheme.tertiaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.lock_outline,
                    color: colorScheme.onTertiaryContainer,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Izin Akses Diperlukan',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onTertiaryContainer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _pesanPermissionDitolak!,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onTertiaryContainer,
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () =>
                    _prosesAmbilFoto(dariKamera: _terakhirDariKamera),
                icon: const Icon(Icons.refresh),
                label: const Text('Minta Izin Ulang'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. State Error Perangkat atau Package + Tombol Coba Lagi
    if (_pesanError != null) {
      return Card(
        color: colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.error_outline,
                    color: colorScheme.onErrorContainer,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Gagal Mengambil Foto',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _pesanError!,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () =>
                    _prosesAmbilFoto(dariKamera: _terakhirDariKamera),
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 4. State Berhasil: Pratinjau Foto Terpilih
    if (_fotoTerpilih != null) {
      return Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.memory(
              _fotoTerpilih!.bytes,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(Icons.image_outlined, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _fotoTerpilih!.namaFile,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Ukuran: ${_fotoTerpilih!.ukuranFormatted}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Hapus foto',
                    onPressed: _hapusLampiran,
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // 5. State Awal: Belum ada foto yang dipilih
    return Container(
      height: 160,
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
        color: colorScheme.surfaceContainerLowest,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_a_photo_outlined,
              size: 40,
              color: colorScheme.outline,
            ),
            const SizedBox(height: 8),
            Text(
              'Belum ada foto kondisi alat yang dipilih',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}