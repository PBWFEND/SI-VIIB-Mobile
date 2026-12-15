import 'package:image_picker/image_picker.dart';

/// Service akses kamera dan galeri. Tidak berisi widget atau UI.
class FotoService {
  final ImagePicker _picker;
  FotoService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  /// Mengembalikan XFile jika berhasil, null jika pengguna membatalkan.
  Future<XFile?> ambilDariKamera() {
    return _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      maxWidth: 1600,
    );
  }

  /// Mengembalikan XFile jika berhasil, null jika pengguna membatalkan.
  Future<XFile?> pilihDariGaleri() {
    return _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1600,
    );
  }
}
