// Bantuan: Gemini — service layer fitur perangkat kamera/galeri (image_picker) untuk Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Kelas pengecualian khusus ketika izin perangkat (permission) ditolak
class PermissionDitolakException implements Exception {
  const PermissionDitolakException(this.pesan);
  final String pesan;

  @override
  String toString() => pesan;
}

/// Model hasil berkas gambar yang telah tervalidasi oleh service
class HasilLampiranBukti {
  const HasilLampiranBukti({
    required this.namaFile,
    required this.path,
    required this.bytes,
    required this.ukuranKb,
    required this.sumber,
  });

  final String namaFile;
  final String path;
  final Uint8List bytes;
  final double ukuranKb;
  final String sumber;
}

/// Service Layer: Mengisolasi package image_picker, validasi file, dan siklus permission
class LampiranBuktiService {
  LampiranBuktiService({ImagePicker? picker})
      : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  static const int _batasUkuranBytes = 5 * 1024 * 1024; // Maksimal 5 MB
  static const List<String> _ekstensiDiizinkan = [
    'jpg',
    'jpeg',
    'png',
    'webp',
  ];

  /// Mengambil gambar dari Kamera atau Galeri.
  /// Mengembalikan null apabila pengguna membatalkan aksi (bukan error).
  Future<HasilLampiranBukti?> pilihBuktiGambar({
    required ImageSource sumber,
  }) async {
    try {
      final XFile? fileTerpilih = await _picker.pickImage(
        source: sumber,
        maxWidth: 1600,
        imageQuality: 85,
      );

      // Jika pengguna menekan tombol batal / kembali pada kamera atau galeri
      if (fileTerpilih == null) {
        return null;
      }

      // Validasi format ekstensi berkas
      final String nama = fileTerpilih.name;
      final String ekstensi =
          nama.contains('.') ? nama.split('.').last.toLowerCase() : 'jpg';
      if (!_ekstensiDiizinkan.contains(ekstensi)) {
        throw Exception(
          'Format berkas ".$ekstensi" tidak didukung. Gunakan JPG, PNG, atau WEBP.',
        );
      }

      // Baca bytes gambar (kompatibel lintas platform: Web Chrome, Android, iOS)
      final Uint8List dataBytes = await fileTerpilih.readAsBytes();
      if (dataBytes.length > _batasUkuranBytes) {
        throw Exception(
          'Ukuran gambar melebihi batas maksimal 5 MB. Pilih gambar yang lebih kecil.',
        );
      }

      final double ukuranKb = dataBytes.length / 1024;

      return HasilLampiranBukti(
        namaFile: nama,
        path: fileTerpilih.path,
        bytes: dataBytes,
        ukuranKb: ukuranKb,
        sumber: sumber == ImageSource.camera ? 'Kamera Perangkat' : 'Galeri',
      );
    } on PlatformException catch (e) {
      final String kode = e.code.toLowerCase();
      if (kode.contains('denied') ||
          kode.contains('permission') ||
          kode.contains('access')) {
        throw const PermissionDitolakException(
          'Izin akses kamera/galeri ditolak. Aktifkan izin pada pengaturan aplikasi atau peramban Anda.',
        );
      }
      throw Exception(
        'Perangkat gagal mengakses media (${e.message ?? e.code}).',
      );
    } catch (e) {
      if (e is PermissionDitolakException) {
        rethrow;
      }
      throw Exception(
        'Gagal memproses gambar: ${e.toString().replaceFirst('Exception: ', '')}',
      );
    }
  }
}