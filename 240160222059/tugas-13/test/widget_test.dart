// Bantuan: Gemini — unit test validator & widget test alur pemesanan, anti double-submit, dan regresi hapus Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:generasi_coffee_testing_debugging/main.dart';
import 'package:generasi_coffee_testing_debugging/validators/pesanan_validator.dart';

void main() {
  group('Unit Test — PesananValidator', () {
    test('UT-01: Menolak nama kosong dan menerima nama valid', () {
      expect(
        PesananValidator.validasiNamaPelanggan('   '),
        'Nama pelanggan wajib diisi.',
      );
      expect(PesananValidator.validasiNamaPelanggan('Gilang Nugraha'), isNull);
    });

    test('UT-02: Menolak format email salah dan rentang jumlah cup di luar 1-20', () {
      expect(
        PesananValidator.validasiEmailStruk('gilang@'),
        'Format email tidak valid.',
      );
      expect(
        PesananValidator.validasiJumlahCup('25'),
        'Jumlah pesanan harus angka 1 hingga 20 cup.',
      );
      expect(PesananValidator.validasiJumlahCup('2'), isNull);
    });
  });

  group('Widget Test — HalamanPemesananTeruji', () {
    testWidgets('WT-01: Menampilkan pesan validasi saat field wajib kosong ditekan Simpan', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const GenerasiCoffeeTestingApp());

      await tester.tap(find.byKey(const Key('btn_simpan')));
      await tester.pump();

      expect(find.text('Nama pelanggan wajib diisi.'), findsOneWidget);
      expect(find.text('Email penerima struk wajib diisi.'), findsOneWidget);
      expect(find.text('Daftar Antrean Pesanan (0)'), findsOneWidget);
    });

    testWidgets('WT-02: Input valid menyimpan satu data ke daftar antrean', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const GenerasiCoffeeTestingApp());

      await tester.enterText(
        find.byKey(const Key('field_nama')),
        'Gilang Nugraha',
      );
      await tester.enterText(
        find.byKey(const Key('field_email')),
        'gilang@kampus.ac.id',
      );
      await tester.enterText(find.byKey(const Key('field_jumlah')), '2');

      await tester.tap(find.byKey(const Key('btn_simpan')));
      await tester.pump(const Duration(milliseconds: 350));

      expect(find.text('Daftar Antrean Pesanan (1)'), findsOneWidget);
      expect(find.text('Gilang Nugraha • 2x'), findsOneWidget);
    });

    testWidgets('WT-03 (Regresi BUG-01): Klik tombol Simpan dua kali cepat hanya menghasilkan 1 data', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const GenerasiCoffeeTestingApp());

      await tester.enterText(
        find.byKey(const Key('field_nama')),
        'Aulia Putri',
      );
      await tester.enterText(
        find.byKey(const Key('field_email')),
        'aulia@email.com',
      );

      // Tap pertama memulai proses simpan async (300 ms)
      await tester.tap(find.byKey(const Key('btn_simpan')));
      await tester.pump(const Duration(milliseconds: 50));

      // Pastikan tombol dalam keadaan nonaktif ('Menyimpan...')
      expect(find.text('Menyimpan...'), findsOneWidget);

      // Tap kedua saat proses masih berlangsung
      await tester.tap(find.byKey(const Key('btn_simpan')));
      await tester.pump(const Duration(milliseconds: 350));

      // Hanya boleh tercipta 1 pesanan, bukan 2 data ganda
      expect(find.text('Daftar Antrean Pesanan (1)'), findsOneWidget);
      expect(find.text('Aulia Putri • 1x'), findsOneWidget);
    });

    testWidgets('WT-04 (Regresi BUG-02): Menghapus item berdasarkan ID menghapus item yang tepat', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const GenerasiCoffeeTestingApp());

      // Tambah pesanan #1
      await tester.enterText(find.byKey(const Key('field_nama')), 'Pelanggan Satu');
      await tester.enterText(find.byKey(const Key('field_email')), 'satu@mail.com');
      await tester.tap(find.byKey(const Key('btn_simpan')));
      await tester.pump(const Duration(milliseconds: 350));

      // Tambah pesanan #2
      await tester.enterText(find.byKey(const Key('field_nama')), 'Pelanggan Dua');
      await tester.enterText(find.byKey(const Key('field_email')), 'dua@mail.com');
      await tester.tap(find.byKey(const Key('btn_simpan')));
      await tester.pump(const Duration(milliseconds: 350));

      expect(find.text('Daftar Antrean Pesanan (2)'), findsOneWidget);

      // Hapus pesanan #1 via key unik btn_hapus_1
      await tester.tap(find.byKey(const Key('btn_hapus_1')));
      await tester.pump();

      expect(find.text('Daftar Antrean Pesanan (1)'), findsOneWidget);
      expect(find.text('Pelanggan Satu • 1x'), findsNothing);
      expect(find.text('Pelanggan Dua • 1x'), findsOneWidget);
    });
  });
}