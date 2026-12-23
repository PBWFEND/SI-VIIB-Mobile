
import 'package:image_picker/image_picker.dart';

class LayananGambar {
  final ImagePicker _imagePicker = ImagePicker();

  // Mengambil gambar dari kamera
  Future<XFile?> ambilDariKamera() async {
    try {
      final XFile? gambar = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1600,
        imageQuality: 80,
      );

      return gambar;
    } catch (e) {
      throw Exception('Gagal mengambil gambar dari kamera: $e');
    }
  }

  // Mengambil gambar dari galeri
  Future<XFile?> ambilDariGaleri() async {
    try {
      final XFile? gambar = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 80,
      );

      return gambar;
    } catch (e) {
      throw Exception('Gagal mengambil gambar dari galeri: $e');
    }
  }
}
