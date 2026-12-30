import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class HasilLampiran {
  const HasilLampiran({this.bytes, this.namaFile, this.pesanError});

  final Uint8List? bytes;
  final String? namaFile;
  final String? pesanError;

  bool get dibatalkan => bytes == null && pesanError == null;
}

class LampiranFotoService {
  LampiranFotoService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;
  static const int _maksUkuranBytes = 5 * 1024 * 1024; // 5 MB

  Future<HasilLampiran> pilihFoto(ImageSource sumber) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: sumber,
        imageQuality: 85,
      );

      if (file == null) {
        return const HasilLampiran();
      }

      final bytes = await file.readAsBytes();
      if (bytes.length > _maksUkuranBytes) {
        return const HasilLampiran(
          pesanError: 'Ukuran foto melebihi batas maksimal 5 MB.',
        );
      }

      return HasilLampiran(bytes: bytes, namaFile: file.name);
    } on PlatformException {
      return const HasilLampiran(
        pesanError:
            'Akses kamera atau galeri ditolak. Periksa izin perangkat lalu coba lagi.',
      );
    } catch (_) {
      return const HasilLampiran(
        pesanError: 'Gagal memuat berkas foto. Silakan coba lagi.',
      );
    }
  }
}