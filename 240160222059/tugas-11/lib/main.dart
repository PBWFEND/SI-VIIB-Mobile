// Bantuan: Gemini — antarmuka lampiran bukti pembayaran Generasi Coffee dengan penanganan state fitur perangkat lengkap
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/lampiran_bukti_service.dart';

void main() {
  runApp(const GenerasiCoffeeDeviceApp());
}

// Alias agar test/widget_test.dart bawaan Flutter tidak memunculkan error
class MyApp extends GenerasiCoffeeDeviceApp {
  const MyApp({super.key});
}

class GenerasiCoffeeDeviceApp extends StatelessWidget {
  const GenerasiCoffeeDeviceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — Fitur Perangkat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const HalamanKonfirmasiBuktiBayar(),
    );
  }
}

class HalamanKonfirmasiBuktiBayar extends StatefulWidget {
  const HalamanKonfirmasiBuktiBayar({super.key});

  @override
  State<HalamanKonfirmasiBuktiBayar> createState() =>
      _HalamanKonfirmasiBuktiBayarState();
}

class _HalamanKonfirmasiBuktiBayarState
    extends State<HalamanKonfirmasiBuktiBayar> {
  final LampiranBuktiService _lampiranService = LampiranBuktiService();

  bool _sedangMemuat = false;
  HasilLampiranBukti? _lampiranAktif;
  String? _pesanPermissionDitolak;
  String? _pesanError;
  ImageSource _sumberTerakhir = ImageSource.gallery;
  bool _pesananTerkirim = false;

  /// Menjalankan pemilihan gambar dari Kamera atau Galeri melalui Service Layer
  Future<void> _prosesPilihGambar(ImageSource sumber) async {
    setState(() {
      _sedangMemuat = true;
      _pesanPermissionDitolak = null;
      _pesanError = null;
      _sumberTerakhir = sumber;
    });

    try {
      final HasilLampiranBukti? hasil =
          await _lampiranService.pilihBuktiGambar(sumber: sumber);

      if (!mounted) return;

      // Kondisi 3: Pengguna membatalkan pemilihan (hasil == null)
      // State _lampiranAktif sebelumnya tetap dipertahankan dan BUKAN dianggap error
      if (hasil == null) {
        setState(() {
          _sedangMemuat = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Pemilihan gambar dibatalkan. Data sebelumnya tetap dipertahankan.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      // Kondisi 2: Berhasil memperoleh gambar valid
      setState(() {
        _lampiranAktif = hasil;
        _sedangMemuat = false;
        _pesananTerkirim = false;
      });
    } on PermissionDitolakException catch (e) {
      if (!mounted) return;
      // Kondisi 4: Permission ditolak
      setState(() {
        _pesanPermissionDitolak = e.pesan;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      // Kondisi 5: Error perangkat atau validasi file
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  /// Simulasi skenario uji Permission Ditolak untuk verifikasi pada target Web
  void _simulasikanPermissionDitolak() {
    setState(() {
      _sedangMemuat = false;
      _pesanError = null;
      _pesanPermissionDitolak =
          'Izin akses kamera ditolak oleh pengguna. Silakan buka Pengaturan Aplikasi > Izin > Kamera untuk mengaktifkan akses.';
    });
  }

  /// Simulasi skenario uji Error Perangkat untuk verifikasi pada target Web
  void _simulasikanErrorPerangkat() {
    setState(() {
      _sedangMemuat = false;
      _pesanPermissionDitolak = null;
      _pesanError =
          'Modul kamera perangkat tidak merespons atau berkas gambar rusak.';
    });
  }

  void _kirimKonfirmasiPesanan() {
    if (_lampiranAktif == null) return;
    setState(() {
      _pesananTerkirim = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Bukti pembayaran "${_lampiranAktif!.namaFile}" berhasil dilampirkan ke pesanan #ORD-2026!',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee — Bukti Pembayaran'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Ringkasan Transaksi Pesanan Kopi
          Card(
            color: skemaWarna.secondaryContainer,
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pesanan #ORD-2026 • Meja 04',
                        style: gayaTeks.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: skemaWarna.onSecondaryContainer,
                        ),
                      ),
                      Chip(
                        label: Text(
                          _pesananTerkirim
                              ? 'Terverifikasi'
                              : 'Menunggu Bukti QRIS',
                          style: gayaTeks.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '2x Kopi Susu Gula Aren Generasi (Ice, Less Sugar)',
                    style: gayaTeks.bodyMedium?.copyWith(
                      color: skemaWarna.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Total Tagihan QRIS: Rp 36.000',
                    style: gayaTeks.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: skemaWarna.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Tombol Aksi Kamera & Galeri
          Text(
            'Lampirkan Foto Bukti Transfer / QRIS',
            style: gayaTeks.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Pilih foto dari galeri atau ambil langsung menggunakan kamera perangkat (JPG/PNG, maks. 5 MB).',
            style: gayaTeks.bodySmall?.copyWith(
              color: skemaWarna.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _sedangMemuat
                      ? null
                      : () => _prosesPilihGambar(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt_rounded),
                  label: const Text('Ambil Kamera'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _sedangMemuat
                      ? null
                      : () => _prosesPilihGambar(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_rounded),
                  label: const Text('Pilih Galeri'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Area Status & Preview Hasil Fitur Perangkat
          _bangunAreaStatusLampiran(skemaWarna, gayaTeks),
          const SizedBox(height: 20),

          // Tombol Konfirmasi Kirim Pesanan dengan Bukti
          FilledButton.icon(
            onPressed: (_lampiranAktif != null && !_sedangMemuat)
                ? _kirimKonfirmasiPesanan
                : null,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: const Text('Kirim Konfirmasi Pembayaran'),
          ),
          const Divider(height: 32),

          // Panel Simulasi Skenario Uji (Permission Ditolak & Error)
          Text(
            'Simulasi Skenario Uji Lifecycle (Target Web/Demo)',
            style: gayaTeks.labelLarge?.copyWith(
              color: skemaWarna.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.lock_outline, size: 18),
                label: const Text('Uji Permission Ditolak'),
                onPressed: _simulasikanPermissionDitolak,
              ),
              ActionChip(
                avatar: const Icon(Icons.error_outline, size: 18),
                label: const Text('Uji Error Perangkat'),
                onPressed: _simulasikanErrorPerangkat,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bangunAreaStatusLampiran(
    ColorScheme skemaWarna,
    TextTheme gayaTeks,
  ) {
    // 1. STATE LOADING
    if (_sedangMemuat) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(28.0),
          child: Column(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 14),
              Text(
                'Mengakses kamera/galeri perangkat...',
                style: gayaTeks.titleSmall,
              ),
            ],
          ),
        ),
      );
    }

    // 2. STATE PERMISSION DITOLAK
    if (_pesanPermissionDitolak != null) {
      return Card(
        color: skemaWarna.tertiaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(
                Icons.no_photography_rounded,
                size: 44,
                color: skemaWarna.onTertiaryContainer,
              ),
              const SizedBox(height: 10),
              Text(
                'Izin Perangkat Diperlukan',
                style: gayaTeks.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: skemaWarna.onTertiaryContainer,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _pesanPermissionDitolak!,
                textAlign: TextAlign.center,
                style: gayaTeks.bodySmall?.copyWith(
                  color: skemaWarna.onTertiaryContainer,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: () => _prosesPilihGambar(_sumberTerakhir),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Minta Izin & Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. STATE ERROR
    if (_pesanError != null) {
      return Card(
        color: skemaWarna.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(
                Icons.broken_image_outlined,
                size: 44,
                color: skemaWarna.onErrorContainer,
              ),
              const SizedBox(height: 10),
              Text(
                'Gagal Memuat Gambar',
                style: gayaTeks.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: skemaWarna.onErrorContainer,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _pesanError!,
                textAlign: TextAlign.center,
                style: gayaTeks.bodySmall?.copyWith(
                  color: skemaWarna.onErrorContainer,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => _prosesPilihGambar(_sumberTerakhir),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 4. STATE BERHASIL (Preview Gambar Terpilih)
    if (_lampiranAktif != null) {
      final HasilLampiranBukti lampiran = _lampiranAktif!;
      return Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Image.memory(
                lampiran.bytes,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  Icon(Icons.verified_rounded, color: skemaWarna.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lampiran.namaFile,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: gayaTeks.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${lampiran.sumber} • ${lampiran.ukuranKb.toStringAsFixed(1)} KB',
                          style: gayaTeks.bodySmall?.copyWith(
                            color: skemaWarna.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Hapus Lampiran',
                    onPressed: () {
                      setState(() {
                        _lampiranAktif = null;
                        _pesananTerkirim = false;
                      });
                    },
                    icon: Icon(Icons.delete_outline, color: skemaWarna.error),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // 5. STATE AWAL (Belum Ada Foto)
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(
              Icons.add_photo_alternate_outlined,
              size: 48,
              color: skemaWarna.outline,
            ),
            const SizedBox(height: 10),
            Text(
              'Belum ada foto bukti pembayaran dipilih',
              style: gayaTeks.titleSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Gunakan tombol Ambil Kamera atau Pilih Galeri di atas.',
              style: gayaTeks.bodySmall?.copyWith(
                color: skemaWarna.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}