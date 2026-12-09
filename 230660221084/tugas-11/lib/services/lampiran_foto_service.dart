// Tugas 11 — Service Layer Fitur Perangkat (Kamera & Galeri — Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Model data keluaran fitur perangkat untuk lampiran bukti pesanan.
class DataLampiranFoto {
  const DataLampiranFoto({
    required this.namaFile,
    required this.bytes,
    required this.ukuranBytes,
    required this.sumber,
  });

  final String namaFile;
  final Uint8List bytes;
  final int ukuranBytes;
  final String sumber;

  String get ukuranFormatted {
    final kb = ukuranBytes / 1024;
    if (kb >= 1024) {
      return '${(kb / 1024).toStringAsFixed(2)} MB';
    }
    return '${kb.toStringAsFixed(1)} KB';
  }
}

/// Pengecualian khusus ketika izin kamera atau galeri ditolak pengguna/sistem.
class IzinPerangkatDitolakException implements Exception {
  const IzinPerangkatDitolakException(this.pesan);
  final String pesan;

  @override
  String toString() => pesan;
}

/// Pengecualian khusus ketika berkas tidak memenuhi aturan format/ukuran.
class ValidasiLampiranException implements Exception {
  const ValidasiLampiranException(this.pesan);
  final String pesan;

  @override
  String toString() => pesan;
}

/// Lapisan Service — mengisolasi package image_picker dan validasi berkas dari widget.
class LampiranFotoService {
  LampiranFotoService({ImagePicker? picker})
      : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  static const int _batasUkuranBytes = 5 * 1024 * 1024; // Maksimal 5 MB
  static const List<String> _ekstensiDiizinkan = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];

  /// Mengambil foto langsung dari kamera perangkat.
  /// Mengembalikan null apabila pengguna membatalkan pengambilan foto.
  Future<DataLampiranFoto?> ambilDariKamera() {
    return _prosesPemilihan(
      source: ImageSource.camera,
      labelSumber: 'Kamera Perangkat',
    );
  }

  /// Memilih gambar dari galeri / penyimpanan perangkat.
  /// Mengembalikan null apabila pengguna membatalkan pemilihan gambar.
  Future<DataLampiranFoto?> pilihDariGaleri() {
    return _prosesPemilihan(
      source: ImageSource.gallery,
      labelSumber: 'Galeri / File Perangkat',
    );
  }

  Future<DataLampiranFoto?> _prosesPemilihan({
    required ImageSource source,
    required String labelSumber,
  }) async {
    try {
      final XFile? fileTerpilih = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );

      // Nilai null berarti pengguna membatalkan aksi (bukan error sistem)
      if (fileTerpilih == null) {
        return null;
      }

      // Validasi ekstensi format gambar
      final nama = fileTerpilih.name;
      final ekstensi = nama.contains('.')
          ? nama.split('.').last.toLowerCase()
          : '';
      if (ekstensi.isNotEmpty && !_ekstensiDiizinkan.contains(ekstensi)) {
        throw const ValidasiLampiranException(
          'Format berkas tidak didukung. Gunakan gambar JPG, JPEG, PNG, atau WEBP.',
        );
      }

      final Uint8List bytes = await fileTerpilih.readAsBytes();
      if (bytes.isEmpty) {
        throw Exception('Berkas gambar kosong atau gagal dibaca oleh perangkat.');
      }

      if (bytes.length > _batasUkuranBytes) {
        throw const ValidasiLampiranException(
          'Ukuran gambar melebihi batas maksimal 5 MB. Silakan pilih gambar yang lebih ringkas.',
        );
      }

      return DataLampiranFoto(
        namaFile: nama,
        bytes: bytes,
        ukuranBytes: bytes.length,
        sumber: labelSumber,
      );
    } on IzinPerangkatDitolakException {
      rethrow;
    } on ValidasiLampiranException {
      rethrow;
    } on PlatformException catch (e) {
      final kode = e.code.toLowerCase();
      if (kode.contains('denied') || kode.contains('permission')) {
        throw IzinPerangkatDitolakException(
          source == ImageSource.camera
              ? 'Izin akses kamera ditolak. Aktifkan izin kamera pada pengaturan browser atau perangkat Anda untuk mengambil foto bukti pembayaran.'
              : 'Izin akses galeri/penyimpanan ditolak. Aktifkan izin akses media pada pengaturan perangkat Anda.',
        );
      }
      throw Exception(
        'Perangkat gagal membuka ${labelSumber.toLowerCase()}: ${e.message ?? e.code}',
      );
    } catch (e) {
      throw Exception('Terjadi kesalahan saat memproses gambar: $e');
    }
  }
}