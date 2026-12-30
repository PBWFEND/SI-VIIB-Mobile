import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labkit_mobile/main.dart';
import 'package:labkit_mobile/services/pengajuan_repository.dart';
import 'package:labkit_mobile/validators/pengajuan_validator.dart';

void main() {
  group('Unit Test PengajuanValidator', () {
    test('validasiDurasi menolak nilai di luar rentang 1-8 jam', () {
      expect(PengajuanValidator.validasiDurasi('0'), isNotNull);
      expect(PengajuanValidator.validasiDurasi('10'), isNotNull);
      expect(PengajuanValidator.validasiDurasi('2'), isNull);
    });

    test('validasiEmail memeriksa format email dasar', () {
      expect(PengajuanValidator.validasiEmail('bukan-email'), isNotNull);
      expect(
        PengajuanValidator.validasiEmail('cecilia@student.unsap.ac.id'),
        isNull,
      );
    });
  });

  group('Widget Test Regresi LabKit Mobile', () {
    testWidgets('menampilkan pesan validasi saat field wajib kosong',
        (tester) async {
      final repo = PengajuanRepository(dataAwal: const []);
      await tester.pumpWidget(LabKitApp(repository: repo));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('tombol_tambah')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump();

      expect(find.text('Nama pemohon wajib diisi.'), findsOneWidget);
      expect(find.text('Email mahasiswa wajib diisi.'), findsOneWidget);
    });

    testWidgets('mencegah duplikasi data saat tombol simpan diketuk cepat',
        (tester) async {
      final repo = PengajuanRepository(dataAwal: const []);
      await tester.pumpWidget(LabKitApp(repository: repo));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('tombol_tambah')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('input_nama')), 'Cecilia');
      await tester.enterText(
        find.byKey(const Key('input_email')),
        'cecilia@student.unsap.ac.id',
      );
      await tester.enterText(
        find.byKey(const Key('input_alat')),
        'Laptop Dell XPS 13',
      );
      await tester.enterText(find.byKey(const Key('input_durasi')), '2');

      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pumpAndSettle();

      expect(find.text('Daftar Pengajuan (1)'), findsOneWidget);
    });
  });
}