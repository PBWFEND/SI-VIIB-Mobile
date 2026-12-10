// Tugas 16 (UAS): Widget Test Otomatis Final Release v1.0.0
// Nama  : Reina Anatasya Kusumah Putri
// NIM   : 230660221103
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kantin_kampus_digital_final/main.dart';

void main() {
  testWidgets('TC-01 & TC-02: Menampilkan daftar awal dan menambah pesanan valid',
      (tester) async {
    await tester.pumpWidget(const KantinKampusFinalApp());

    // Daftar awal memuat 3 pesanan
    expect(find.text('Semua (3)'), findsOneWidget);
    expect(find.text('Nasi Goreng Spesial Kampus (2x)'), findsOneWidget);

    // Buka form tambah pesanan
    await tester.tap(find.byKey(const Key('fab_buat_pesanan')));
    await tester.pumpAndSettle();

    // Uji validasi kosong terlebih dahulu
    await tester.tap(find.byKey(const Key('btn_simpan_pesanan')));
    await tester.pump();
    expect(find.text('Nama pemesan wajib diisi.'), findsOneWidget);

    // Isi seluruh input valid
    await tester.enterText(
      find.byKey(const Key('field_nama')),
      'Reina Anatasya',
    );
    await tester.enterText(
      find.byKey(const Key('field_menu')),
      'Mie Ayam Bakso',
    );
    await tester.enterText(find.byKey(const Key('field_porsi')), '2');
    await tester.enterText(find.byKey(const Key('field_meja')), '9');

    await tester.tap(find.byKey(const Key('btn_simpan_pesanan')));
    await tester.pumpAndSettle();

    // Pesanan baru KTN-004 langsung masuk ke daftar utama
    expect(find.text('Semua (4)'), findsOneWidget);
    expect(find.text('Mie Ayam Bakso (2x)'), findsOneWidget);
  });

  testWidgets('TC-04: Menyaring daftar dan menampilkan keadaan kosong saat nihil',
      (tester) async {
    await tester.pumpWidget(const KantinKampusFinalApp());

    // Awalnya belum ada pesanan berstatus Dibatalkan
    await tester.tap(find.text('Dibatalkan'));
    await tester.pump();

    expect(
      find.text('Belum ada pesanan pada kategori ini.'),
      findsOneWidget,
    );

    // Reset filter kembali ke semua
    await tester.tap(find.text('Tampilkan Semua'));
    await tester.pump();

    expect(find.text('Nasi Goreng Spesial Kampus (2x)'), findsOneWidget);
  });
}