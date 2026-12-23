import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/foto_service.dart';

void main() {
  runApp(const LabKitFiturPerangkatApp());
}

class LabKitFiturPerangkatApp extends StatelessWidget {
  const LabKitFiturPerangkatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — Bukti Foto Alat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanLampiranFoto(),
    );
  }
}

class HalamanLampiranFoto extends StatefulWidget {
  const HalamanLampiranFoto({super.key});

  @override
  State<HalamanLampiranFoto> createState() => _HalamanLampiranFotoState();
}

class _HalamanLampiranFotoState extends State<HalamanLampiranFoto> {
  final FotoService _fotoService = FotoService();

  bool _sedangMemuat = false;
  XFile? _fotoTerpilih;
  Uint8List? _bytesFoto;
  StatusAmbilFoto? _statusTerakhir;
  String? _pesanStatus;

  Future<void> _ambilFoto({required bool dariKamera}) async {
    setState(() {
      _sedangMemuat = true;
      _pesanStatus = null;
    });

    final hasil = dariKamera
        ? await _fotoService.ambilDariKamera()
        : await _fotoService.pilihDariGaleri();

    if (!mounted) return;

    setState(() {
      _sedangMemuat = false;
      _statusTerakhir = hasil.status;
      _pesanStatus = hasil.pesan;

      // Hanya perbarui foto jika berhasil.
      // Saat dibatalkan (null), state foto sebelumnya tetap dipertahankan.
      if (hasil.status == StatusAmbilFoto.berhasil) {
        _fotoTerpilih = hasil.file;
        _bytesFoto = hasil.bytes;
      }
    });

    if (hasil.pesan != null && hasil.status == StatusAmbilFoto.dibatalkan) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(hasil.pesan!),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _hapusFoto() {
    setState(() {
      _fotoTerpilih = null;
      _bytesFoto = null;
      _statusTerakhir = null;
      _pesanStatus = null;
    });
  }

  void _simpanPengajuanDenganBukti() {
    if (_fotoTerpilih == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lampirkan foto bukti kondisi alat terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pengajuan berhasil disiapkan dengan bukti "${_fotoTerpilih!.name}".',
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
        title: const Text('Bukti Kondisi Alat — LabKit'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Lampiran Foto Kondisi Alat',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Ambil foto melalui kamera atau pilih dari galeri sebagai bukti '
            'kondisi fisik alat sebelum peminjaman diproses laboran.',
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),

          // Banner informasi untuk permission ditolak atau error
          if (_pesanStatus != null &&
              (_statusTerakhir == StatusAmbilFoto.permissionDitolak ||
                  _statusTerakhir == StatusAmbilFoto.error))
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _statusTerakhir == StatusAmbilFoto.permissionDitolak
                    ? colorScheme.secondaryContainer
                    : colorScheme.errorContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _statusTerakhir == StatusAmbilFoto.permissionDitolak
                        ? Icons.lock_outline
                        : Icons.error_outline,
                    color: _statusTerakhir == StatusAmbilFoto.permissionDitolak
                        ? colorScheme.onSecondaryContainer
                        : colorScheme.onErrorContainer,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _statusTerakhir == StatusAmbilFoto.permissionDitolak
                              ? 'Izin Diperlukan'
                              : 'Gagal Memuat Foto',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: _statusTerakhir ==
                                    StatusAmbilFoto.permissionDitolak
                                ? colorScheme.onSecondaryContainer
                                : colorScheme.onErrorContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _pesanStatus!,
                          style: textTheme.bodySmall?.copyWith(
                            color: _statusTerakhir ==
                                    StatusAmbilFoto.permissionDitolak
                                ? colorScheme.onSecondaryContainer
                                : colorScheme.onErrorContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          // Area Preview / Loading / Kosong
          Card(
            elevation: 1,
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              height: 260,
              child: _bangunAreaPreview(colorScheme, textTheme),
            ),
          ),

          if (_fotoTerpilih != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.insert_drive_file_outlined,
                    size: 16, color: colorScheme.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'File: ${_fotoTerpilih!.name} '
                    '(${((_bytesFoto?.length ?? 0) / 1024).toStringAsFixed(1)} KB)',
                    style: textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                TextButton(
                  onPressed: _sedangMemuat ? null : _hapusFoto,
                  child: const Text('Hapus'),
                ),
              ],
            ),
          ],

          const SizedBox(height: 20),

          // Tombol aksi ambil foto & galeri
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _sedangMemuat
                      ? null
                      : () => _ambilFoto(dariKamera: true),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Kamera'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _sedangMemuat
                      ? null
                      : () => _ambilFoto(dariKamera: false),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Galeri'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          FilledButton.tonalIcon(
            onPressed: _sedangMemuat ? null : _simpanPengajuanDenganBukti,
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Gunakan Foto untuk Pengajuan'),
          ),
        ],
      ),
    );
  }

  Widget _bangunAreaPreview(ColorScheme colorScheme, TextTheme textTheme) {
    if (_sedangMemuat) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Memproses foto perangkat...'),
          ],
        ),
      );
    }

    if (_bytesFoto != null) {
      return Image.memory(
        _bytesFoto!,
        fit: BoxFit.cover,
        width: double.infinity,
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_a_photo_outlined,
              size: 56,
              color: colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              'Belum ada foto bukti kondisi alat',
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Tekan Kamera atau Galeri untuk melampirkan bukti.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}