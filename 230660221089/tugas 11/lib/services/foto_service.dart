import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Status hasil operasi pengambilan foto perangkat.
enum StatusAmbilFoto {
  berhasil,
  dibatalkan,
  permissionDitolak,
  error,
}

/// Objek hasil terstruktur agar widget UI mudah membedakan
/// berhasil, dibatalkan (null), permission ditolak, dan error.
class HasilFoto {
  const HasilFoto({
    required this.status,
    this.file,
    this.bytes,
    this.pesan,
  });

  final StatusAmbilFoto status;
  final XFile? file;
  final Uint8List? bytes;
  final String? pesan;
}

/// Service layer yang memisahkan package `image_picker` dan
/// penanganan PlatformException dari widget antarmuka.
class FotoService {
  FotoService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Batas maksimal ukuran file foto (5 MB).
  static const int _maksUkuranBytes = 5 * 1024 * 1024;

  /// Mengambil foto bukti kondisi alat melalui kamera perangkat.
  Future<HasilFoto> ambilDariKamera() {
    return _prosesPemilihan(ImageSource.camera);
  }

  /// Memilih foto bukti kondisi alat dari galeri perangkat.
  Future<HasilFoto> pilihDariGaleri() {
    return _prosesPemilihan(ImageSource.gallery);
  }

  Future<HasilFoto> _prosesPemilihan(ImageSource sumber) async {
    try {
      final XFile? hasil = await _picker.pickImage(
        source: sumber,
        maxWidth: 1600,
        imageQuality: 80,
      );

      // Nilai null berarti pengguna membatalkan aksi (bukan error).
      if (hasil == null) {
        return const HasilFoto(
          status: StatusAmbilFoto.dibatalkan,
          pesan: 'Pemilihan foto dibatalkan oleh pengguna.',
        );
      }

      // Validasi ukuran file menggunakan bytes agar kompatibel Web & Mobile.
      final Uint8List bytes = await hasil.readAsBytes();
      if (bytes.length > _maksUkuranBytes) {
        return const HasilFoto(
          status: StatusAmbilFoto.error,
          pesan: 'Ukuran foto melebihi batas maksimal 5 MB. Silakan pilih foto lain.',
        );
      }

      return HasilFoto(
        status: StatusAmbilFoto.berhasil,
        file: hasil,
        bytes: bytes,
        pesan: 'Foto bukti kondisi alat berhasil dilampirkan.',
      );
    } on PlatformException catch (e) {
      final kode = e.code.toLowerCase();
      final isPermissionIssue = kode.contains('access_denied') ||
          kode.contains('permission') ||
          kode.contains('denied');

      if (isPermissionIssue) {
        return HasilFoto(
          status: StatusAmbilFoto.permissionDitolak,
          pesan:
              'Izin akses ${sumber == ImageSource.camera ? "kamera" : "galeri"} ditolak. '
              'Aktifkan izin pada Pengaturan perangkat untuk melampirkan bukti foto.',
        );
      }

      return HasilFoto(
        status: StatusAmbilFoto.error,
        pesan: 'Perangkat gagal membuka ${sumber == ImageSource.camera ? "kamera" : "galeri"}: '
            '${e.message ?? e.code}',
      );
    } catch (e) {
      return HasilFoto(
        status: StatusAmbilFoto.error,
        pesan: 'Terjadi kesalahan saat memproses foto: $e',
      );
    }
  }
}