// Tugas 13 — Unit Test & Widget Test dengan flutter_test (Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kumo_mentai_testing_debugging/main.dart';
import 'package:kumo_mentai_testing_debugging/validators/pesanan_validator.dart';

void main() {
  group('Unit Test Validator Pemesanan Kumo Mentai', () {
    test('UT-01: validasiNamaPemesan menolak kosong & terlalu pendek, menerima valid', () {
      expect(
        PesananValidator.validasiNamaPemesan('   '),
        'Nama pemesan wajib diisi.',
      );
      expect(
        PesananValidator.validasiNamaPemesan('Ai'),
        'Nama pemesan minimal 3 karakter.',
      );
      expect(
        PesananValidator.validasiNamaPemesan('Aisyah Triwulandari'),
        isNull,
      );
    });

    test('UT-02: validasiNomorWhatsApp & validasiJumlahPorsi memeriksa format dan rentang', () {
      expect(
        PesananValidator.validasiNomorWhatsApp('12345'),
        'Format nomor WhatsApp tidak valid (contoh: 081234567890).',
      );
      expect(
        PesananValidator.validasiNomorWhatsApp('081234567890'),
        isNull,
      );
      expect(
        PesananValidator.validasiJumlahPorsi('0'),
        'Jumlah porsi harus antara 1 sampai 50 porsi.',
      );
      expect(
        PesananValidator.validasiJumlahPorsi('51'),
        'Jumlah porsi harus antara 1 sampai 50 porsi.',
      );
      expect(
        PesananValidator.validasiJumlahPorsi('4'),
        isNull,
      );
    });
  });

  group('Widget Test & Uji Regresi Halaman Pemesanan', () {
    testWidgets('WT-01 (TC-02): menampilkan pesan validasi ketika field wajib kosong', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HalamanPemesananTestingPage()));

      final tombolSimpan = find.byKey(const Key('button_simpan_pesanan'));
      await tester.ensureVisible(tombolSimpan);
      await tester.pumpAndSettle();

      await tester.tap(tombolSimpan);
      await tester.pump();

      expect(find.text('Nama pemesan wajib diisi.'), findsOneWidget);
      expect(find.text('Nomor WhatsApp wajib diisi.'), findsOneWidget);
      expect(find.text('Belum ada pesanan masuk.'), findsOneWidget);
    });

    testWidgets('WT-02 (TC-03): menolak format nomor WhatsApp salah dan tidak menyimpan data', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HalamanPemesananTestingPage()));

      await tester.enterText(
        find.byKey(const Key('field_nama_pemesan')),
        'Nabila Putri',
      );
      await tester.enterText(
        find.byKey(const Key('field_nomor_wa')),
        '998877',
      );

      final tombolSimpan = find.byKey(const Key('button_simpan_pesanan'));
      await tester.ensureVisible(tombolSimpan);
      await tester.pumpAndSettle();

      await tester.tap(tombolSimpan);
      await tester.pump();

      expect(
        find.text('Format nomor WhatsApp tidak valid (contoh: 081234567890).'),
        findsOneWidget,
      );
      expect(find.text('Belum ada pesanan masuk.'), findsOneWidget);
    });

    testWidgets('WT-03 (TC-01 & Regresi BUG-01): double-tap tombol simpan hanya menghasilkan 1 pesanan', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HalamanPemesananTestingPage()));

      await tester.enterText(
        find.byKey(const Key('field_nama_pemesan')),
        'Nabila Putri',
      );
      await tester.enterText(
        find.byKey(const Key('field_nomor_wa')),
        '081234567890',
      );
      await tester.enterText(
        find.byKey(const Key('field_jumlah_porsi')),
        '3',
      );

      final tombolSimpan = find.byKey(const Key('button_simpan_pesanan'));
      await tester.ensureVisible(tombolSimpan);
      await tester.pumpAndSettle();

      // Tap pertama memicu status Menyimpan...
      await tester.tap(tombolSimpan);
      await tester.pump();
      expect(find.text('Menyimpan...'), findsOneWidget);

      // Tap kedua saat masih menyimpan harus diabaikan
      await tester.tap(tombolSimpan);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Daftar Pesanan (1)'), findsOneWidget);
      expect(find.textContaining('Nabila Putri (3 porsi)'), findsOneWidget);
    });

    testWidgets('WT-04 (TC-06 & Regresi BUG-02): menghapus item yang tepat setelah urutan daftar dibalik', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: HalamanPemesananTestingPage()));

      final tombolSimpan = find.byKey(const Key('button_simpan_pesanan'));

      // Tambah Pesanan #1
      await tester.enterText(find.byKey(const Key('field_nama_pemesan')), 'Rani');
      await tester.enterText(find.byKey(const Key('field_nomor_wa')), '081111111111');
      await tester.enterText(find.byKey(const Key('field_jumlah_porsi')), '2');
      await tester.ensureVisible(tombolSimpan);
      await tester.tap(tombolSimpan);
      await tester.pump(const Duration(milliseconds: 400));

      // Tambah Pesanan #2
      await tester.enterText(find.byKey(const Key('field_nama_pemesan')), 'Dina');
      await tester.enterText(find.byKey(const Key('field_nomor_wa')), '082222222222');
      await tester.enterText(find.byKey(const Key('field_jumlah_porsi')), '4');
      await tester.ensureVisible(tombolSimpan);
      await tester.tap(tombolSimpan);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Daftar Pesanan (2)'), findsOneWidget);

      // Balik urutan daftar sehingga Pesanan #2 (Dina) berada di atas Pesanan #1 (Rani)
      final tombolBalik = find.byKey(const Key('button_balik_urutan'));
      await tester.ensureVisible(tombolBalik);
      await tester.tap(tombolBalik);
      await tester.pump();

      // Hapus Pesanan #1 (Rani) berdasarkan Key ID-nya
      final tombolHapusSatu = find.byKey(const ValueKey('hapus_pesanan_1'));
      await tester.ensureVisible(tombolHapusSatu);
      await tester.tap(tombolHapusSatu);
      await tester.pump();

      expect(find.text('Daftar Pesanan (1)'), findsOneWidget);
      expect(find.textContaining('Rani'), findsNothing);
      expect(find.textContaining('Dina (4 porsi)'), findsOneWidget);
    });
  });
}