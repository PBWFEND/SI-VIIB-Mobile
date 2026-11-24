import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Model hasil pemilihan foto yang terisolasi dari tipe package eksternal
class HasilLampiranFoto {
  const HasilLampiranFoto({
    required this.namaFile,
    required this.bytes,
    required this.ukuranByte,
  });

  final String namaFile;
  final Uint8List bytes;
  final int ukuranByte;

  String get ukuranFormatted {
    final kb = ukuranByte / 1024;
    if (kb < 1024) {
      return '${kb.toStringAsFixed(1)} KB';
    }
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(2)} MB';
  }
}

/// Pengecualian khusus ketika izin akses kamera atau galeri ditolak
class PermissionDitolakException implements Exception {
  const PermissionDitolakException(this.pesan);
  final String pesan;

  @override
  String toString() => pesan;
}

/// Lapisan Service: mengisolasi pemanggilan image_picker dan validasi berkas
class LampiranFotoService {
  LampiranFotoService({ImagePicker? picker})
      : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;
  static const int _batasUkuranByte = 5 * 1024 * 1024; // Maksimal 5 MB

  /// Mengambil foto melalui kamera atau galeri.
  /// Mengembalikan null apabila pengguna membatalkan pemilihan.
  Future<HasilLampiranFoto?> pilihFoto({required bool dariKamera}) async {
    try {
      final XFile? fileTerpilih = await _picker.pickImage(
        source: dariKamera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 85,
      );

      // Nilai null berarti pengguna membatalkan aksi, bukan error sistem
      if (fileTerpilih == null) {
        return null;
      }

      final Uint8List dataBytes = await fileTerpilih.readAsBytes();
      final int ukuran = dataBytes.lengthInBytes;

      if (ukuran > _batasUkuranByte) {
        throw Exception(
          'Ukuran foto melebihi batas maksimal 5 MB. Silakan pilih foto yang lebih kecil.',
        );
      }

      return HasilLampiranFoto(
        namaFile: fileTerpilih.name,
        bytes: dataBytes,
        ukuranByte: ukuran,
      );
    } on PlatformException catch (e) {
      final kode = e.code.toLowerCase();
      if (kode.contains('denied') || kode.contains('permission')) {
        throw const PermissionDitolakException(
          'Izin akses kamera atau galeri ditolak. Aktifkan izin perangkat pada pengaturan peramban atau ponsel Anda.',
        );
      }
      throw Exception(
        'Perangkat gagal mengakses media: ${e.message ?? e.code}',
      );
    } catch (e) {
      if (e is PermissionDitolakException) rethrow;
      final pesan = e.toString().replaceFirst('Exception: ', '');
      throw Exception('Terjadi kesalahan saat memproses foto: $pesan');
    }
  }
}