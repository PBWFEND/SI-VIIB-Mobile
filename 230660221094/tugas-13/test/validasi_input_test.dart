
import 'package:flutter_test/flutter_test.dart';

String? validasiWajibDiisi(String? value, String namaField) {
  if (value == null || value.trim().isEmpty) {
    return '$namaField wajib diisi.';
  }

  if (value.trim().length < 2) {
    return '$namaField minimal 2 karakter.';
  }

  return null;
}

void main() {
  group('Pengujian Validasi Input SIPUSKAM', () {
    test('Judul buku tidak boleh kosong', () {
      expect(validasiWajibDiisi('', 'Judul buku'),
          'Judul buku wajib diisi.');
    });

    test('Nama penulis minimal 2 karakter', () {
      expect(validasiWajibDiisi('A', 'Nama penulis'),
          'Nama penulis minimal 2 karakter.');
    });

    test('Kategori tidak boleh kosong', () {
      expect(validasiWajibDiisi('   ', 'Kategori'),
          'Kategori wajib diisi.');
    });

    test('Input valid diterima', () {
      expect(validasiWajibDiisi('Pemrograman Flutter', 'Judul buku'),
          isNull);
    });
  });
}
