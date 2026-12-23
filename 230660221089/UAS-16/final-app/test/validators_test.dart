import 'package:flutter_test/flutter_test.dart';
import 'package:labkit_mobile/utils/validators.dart';

void main() {
  group('Validator Form Pengajuan', () {
    test('nama pemohon menolak kosong dan menerima nama valid', () {
      expect(validasiNamaPemohon('   '), isNotNull);
      expect(validasiNamaPemohon('ab'), isNotNull);
      expect(validasiNamaPemohon('Raka Pratama'), isNull);
    });

    test('durasi menolak non-angka, nol, negatif, dan > 72', () {
      expect(validasiDurasi(''), isNotNull);
      expect(validasiDurasi('abc'), isNotNull);
      expect(validasiDurasi('0'), isNotNull);
      expect(validasiDurasi('-2'), isNotNull);
      expect(validasiDurasi('80'), isNotNull);
      expect(validasiDurasi('3'), isNull);
    });

    test('keperluan menolak input kurang dari 5 karakter', () {
      expect(validasiKeperluan('tes'), isNotNull);
      expect(validasiKeperluan('Praktikum PAB'), isNull);
    });

    test('alatId wajib dipilih', () {
      expect(validasiAlatId(null), isNotNull);
      expect(validasiAlatId('1'), isNull);
    });
  });
}