
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import 'services/lampiran_service.dart';

class HalamanLampiran extends StatefulWidget {
  const HalamanLampiran({super.key});

  @override
  State<HalamanLampiran> createState() => _HalamanLampiranState();
}

class _HalamanLampiranState extends State<HalamanLampiran> {
  final LampiranService _lampiranService = LampiranService();

  PlatformFile? _dokumen;
  bool _loading = false;
  String? _pesanError;

  // Memilih dokumen dari perangkat.
  Future<void> _pilihDokumen() async {
    setState(() {
      _loading = true;
      _pesanError = null;
    });

    try {
      final hasil = await _lampiranService.pilihDokumen();

      if (!mounted) return;

      setState(() {
        // Jika null, pengguna membatalkan pemilihan.
        // Dokumen sebelumnya tetap dipertahankan.
        if (hasil != null) {
          _dokumen = hasil;
        }

        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        _pesanError = 'Gagal memilih dokumen. Silakan coba kembali.';
      });

      debugPrint('Kesalahan memilih dokumen: $e');
    }
  }

  // Mengubah ukuran file menjadi format yang mudah dibaca.
  Future<String> _formatUkuran(PlatformFile file) async {
    final int? ukuran = file.lengthSync() ?? await file.length();

    if (ukuran == null) {
      return 'Ukuran tidak tersedia';
    }

    if (ukuran < 1024) {
      return '$ukuran B';
    }

    if (ukuran < 1024 * 1024) {
      return '${(ukuran / 1024).toStringAsFixed(2)} KB';
    }

    return '${(ukuran / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  @override
  Widget build(BuildContext context) {
    const merahAkademik = Color(0xFFB21F32);
    const merahGelap = Color(0xFF821526);
    const latar = Color(0xFFF7F7F9);

    return Scaffold(
      backgroundColor: latar,
      appBar: AppBar(
        title: const Text(
          'Lampiran Dokumen',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: merahAkademik,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul halaman.
            const Text(
              'Dokumen Pendukung',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF242936),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Pilih surat izin atau proposal kegiatan '
              'yang akan digunakan sebagai lampiran '
              'pengajuan peminjaman fasilitas kampus.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF777D89),
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            // Kartu informasi format dokumen.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: merahAkademik,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Informasi Lampiran',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Format dokumen yang didukung: '
                    'PDF, DOC, dan DOCX.',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tombol memilih dokumen.
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _loading ? null : _pilihDokumen,
                icon: const Icon(Icons.folder_open),
                label: const Text(
                  'Pilih Dokumen',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: merahAkademik,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Indikator loading.
            if (_loading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CircularProgressIndicator(
                        color: merahAkademik,
                      ),
                      SizedBox(height: 12),
                      Text('Sedang memilih dokumen...'),
                    ],
                  ),
                ),
              ),

            // Pesan kesalahan.
            if (_pesanError != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.red.shade200,
                  ),
                ),
                child: Text(
                  _pesanError!,
                  style: TextStyle(
                    color: Colors.red.shade800,
                    fontSize: 13,
                  ),
                ),
              ),

            // Informasi dokumen terpilih.
            if (_dokumen != null) ...[
              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.green.shade200,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green.shade700,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Dokumen Berhasil Dipilih',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.insert_drive_file,
                          size: 42,
                          color: merahGelap,
                        ),
                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _dokumen!.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text(
                                'Tipe: ${(_dokumen!.extension ?? 'Tidak diketahui').toUpperCase()}',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(height: 4),

                              FutureBuilder<String>(
                                future: _formatUkuran(_dokumen!),
                                builder: (context, snapshot) {
                                  return Text(
                                    'Ukuran: ${snapshot.data ?? 'Memeriksa...'}',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ] else if (!_loading) ...[
              const SizedBox(height: 16),

              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.description_outlined,
                      size: 55,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Belum ada dokumen yang dipilih',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 24),

            // Informasi alur aplikasi.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: merahAkademik.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Catatan: Dokumen yang dipilih pada halaman '
                'ini hanya ditampilkan sebagai lampiran. '
                'Pengiriman dokumen ke server belum '
                'termasuk dalam fitur Tugas 11.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: merahGelap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}