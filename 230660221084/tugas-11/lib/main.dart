// Tugas 11 — Integrasi Fitur Perangkat pada Proses Bisnis Kumo Mentai
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'services/lampiran_foto_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — Lampiran Bukti Pesanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HalamanKonfirmasiLampiranPage(),
    );
  }
}

enum _JenisGangguan {
  izinDitolak,
  errorPerangkat,
}

/// Halaman konfirmasi pesanan yang mengintegrasikan fitur kamera/galeri
/// serta menangani state loading, berhasil, dibatalkan, permission ditolak, dan error.
class HalamanKonfirmasiLampiranPage extends StatefulWidget {
  const HalamanKonfirmasiLampiranPage({super.key});

  @override
  State<HalamanKonfirmasiLampiranPage> createState() =>
      _HalamanKonfirmasiLampiranPageState();
}

class _HalamanKonfirmasiLampiranPageState
    extends State<HalamanKonfirmasiLampiranPage> {
  final LampiranFotoService _lampiranService = LampiranFotoService();
  final _formKey = GlobalKey<FormState>();

  final _namaPemesanController = TextEditingController(text: 'Nabila Putri');
  final _kodePesananController = TextEditingController(text: 'KM-2026-014');
  final _catatanController = TextEditingController();

  bool _sedangMemuatFoto = false;
  DataLampiranFoto? _fotoTerpilih;
  _JenisGangguan? _jenisGangguan;
  String? _pesanGangguan;
  bool _sudahTerkirim = false;

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _kodePesananController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  /// Menjalankan pemilihan foto dari kamera atau galeri dan memperbarui state UI.
  Future<void> _ambilFoto({required bool dariKamera}) async {
    setState(() {
      _sedangMemuatFoto = true;
      _jenisGangguan = null;
      _pesanGangguan = null;
    });

    try {
      final DataLampiranFoto? hasil = dariKamera
          ? await _lampiranService.ambilDariKamera()
          : await _lampiranService.pilihDariGaleri();

      if (!mounted) return;

      // Jika hasil == null, pengguna membatalkan pemilihan -> pertahankan state sebelumnya
      if (hasil == null) {
        setState(() {
          _sedangMemuatFoto = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Pemilihan foto dibatalkan. Data sebelumnya tetap dipertahankan.',
            ),
          ),
        );
        return;
      }

      // Berhasil mendapatkan berkas gambar valid
      setState(() {
        _fotoTerpilih = hasil;
        _sedangMemuatFoto = false;
        _sudahTerkirim = false;
      });
    } on IzinPerangkatDitolakException catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemuatFoto = false;
        _jenisGangguan = _JenisGangguan.izinDitolak;
        _pesanGangguan = e.pesan;
      });
    } on ValidasiLampiranException catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemuatFoto = false;
        _jenisGangguan = _JenisGangguan.errorPerangkat;
        _pesanGangguan = e.pesan;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemuatFoto = false;
        _jenisGangguan = _JenisGangguan.errorPerangkat;
        _pesanGangguan = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void _kirimKonfirmasiPesanan() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_fotoTerpilih == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).colorScheme.error,
          content: const Text(
            'Silakan lampirkan foto bukti pembayaran atau patokan lokasi terlebih dahulu.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _sudahTerkirim = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Konfirmasi pesanan ${_kodePesananController.text.trim()} dengan lampiran "${_fotoTerpilih!.namaFile}" berhasil dikirim!',
        ),
      ),
    );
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
            Icon(Icons.photo_camera_outlined, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai — Bukti Pesanan',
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
            // Ringkasan tujuan fitur perangkat dalam proses bisnis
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
                    'Unggah Foto Bukti Transfer / Patokan Lokasi Antar',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Gunakan kamera atau galeri untuk melampirkan bukti pembayaran QRIS/transfer atau foto patokan alamat agar pesanan segera diproses dapur.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Form identitas pesanan
            TextFormField(
              controller: _kodePesananController,
              decoration: const InputDecoration(
                labelText: 'Kode Pesanan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.receipt_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Kode pesanan wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _namaPemesanController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemesan',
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
            const SizedBox(height: 12),
            TextFormField(
              controller: _catatanController,
              decoration: const InputDecoration(
                labelText: 'Keterangan Tambahan (Opsional)',
                hintText: 'Contoh: Transfer BCA a.n. Nabila / Rumah pagar hitam',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.notes_outlined),
              ),
            ),
            const SizedBox(height: 18),

            // Tombol aksi pengambilan foto dari kamera atau galeri
            Text(
              'Lampiran Foto (Maks. 5 MB — JPG/PNG/WEBP)',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: _sedangMemuatFoto
                        ? null
                        : () => _ambilFoto(dariKamera: true),
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: const Text('Ambil Foto (Kamera)'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: _sedangMemuatFoto
                        ? null
                        : () => _ambilFoto(dariKamera: false),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: const Text('Pilih dari Galeri'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Area status & preview fitur perangkat (Loading / Permission / Error / Berhasil / Kosong)
            _bangunAreaStatusLampiran(colorScheme, textTheme),

            const SizedBox(height: 20),

            // Integrasi hasil fitur perangkat ke alur proses bisnis konfirmasi pesanan
            FilledButton.icon(
              onPressed: _sedangMemuatFoto ? null : _kirimKonfirmasiPesanan,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Kirim Konfirmasi Pesanan + Lampiran'),
            ),

            if (_sudahTerkirim && _fotoTerpilih != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      color: colorScheme.onTertiaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Lampiran "${_fotoTerpilih!.namaFile}" telah terhubung ke pesanan ${_kodePesananController.text.trim()} dan siap diverifikasi Admin Dapur.',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onTertiaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _bangunAreaStatusLampiran(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    // 1. State Loading saat kamera/galeri memproses gambar
    if (_sedangMemuatFoto) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(
              'Memproses gambar dari perangkat...',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    // 2. State Permission Ditolak atau Error Perangkat/Validasi
    if (_jenisGangguan != null && _pesanGangguan != null) {
      final adalahIzinDitolak = _jenisGangguan == _JenisGangguan.izinDitolak;

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  adalahIzinDitolak
                      ? Icons.no_photography_outlined
                      : Icons.error_outline,
                  color: colorScheme.onErrorContainer,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    adalahIzinDitolak
                        ? 'Izin Akses Perangkat Ditolak'
                        : 'Gagal Memuat Lampiran Foto',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              _pesanGangguan!,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onErrorContainer,
              ),
            ),
            if (adalahIzinDitolak) ...[
              const SizedBox(height: 6),
              Text(
                'Panduan: Buka Pengaturan Situs di browser (ikon gembok/setelan di bilah alamat) atau Pengaturan Aplikasi di ponsel -> Izin -> aktifkan Kamera/Foto.',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ],
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _ambilFoto(dariKamera: false),
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi via Galeri'),
            ),
          ],
        ),
      );
    }

    // 3. State Berhasil — Menampilkan Preview Gambar & Metadata
    if (_fotoTerpilih != null) {
      final foto = _fotoTerpilih!;
      return Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 220,
              child: Image.memory(
                foto.bytes,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          foto.namaFile,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Sumber: ${foto.sumber} • Ukuran: ${foto.ukuranFormatted}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _fotoTerpilih = null;
                        _sudahTerkirim = false;
                      });
                    },
                    tooltip: 'Hapus Lampiran',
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

    // 4. State Awal (Belum ada foto dipilih)
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(
            Icons.add_a_photo_outlined,
            size: 44,
            color: colorScheme.outline,
          ),
          const SizedBox(height: 8),
          Text(
            'Belum ada foto lampiran yang dipilih.',
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tekan tombol Ambil Foto atau Pilih dari Galeri di atas.',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}