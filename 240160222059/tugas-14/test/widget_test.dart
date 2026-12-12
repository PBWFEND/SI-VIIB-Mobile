// Bantuan: Gemini — widget test alur terintegrasi, sinkronisasi status, dan tata letak responsif Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:generasi_coffee_candidate_release/main.dart';

void main() {
  testWidgets('IT-01: Alur tambah pesanan baru langsung muncul di daftar utama', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GenerasiCoffeeCandidateApp());

    // Tekan tombol Pesanan Baru
    await tester.tap(find.byKey(const Key('fab_tambah_pesanan')));
    await tester.pumpAndSettle();

    // Isi form pesanan baru
    await tester.enterText(
      find.byKey(const Key('input_nama_pelanggan')),
      'Gilang Nugraha',
    );
    await tester.enterText(
      find.byKey(const Key('input_nomor_meja')),
      'Meja 08',
    );
    await tester.enterText(find.byKey(const Key('input_jumlah_cup')), '3');

    // Simpan ke antrean
    await tester.tap(find.byKey(const Key('tombol_simpan_pesanan')));
    await tester.pumpAndSettle();

    // Verifikasi kembali ke daftar utama dan data baru langsung muncul
    expect(find.text('ORD-103 • Gilang Nugraha'), findsOneWidget);
  });

  testWidgets('IT-02: Ubah status di halaman detail langsung menyinkronkan daftar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GenerasiCoffeeCandidateApp());

    // Buka detail ORD-101
    await tester.tap(find.text('ORD-101 • Raka Pratama'));
    await tester.pumpAndSettle();

    // Ubah status menjadi Siap Diambil
    await tester.tap(find.text('Tandai Siap Diambil'));
    await tester.pumpAndSettle();

    // Kembali ke halaman daftar
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Pastikan status terbaru Siap Diambil tampil pada daftar
    expect(find.text('Siap Diambil'), findsWidgets);
  });

  testWidgets('IT-03: Tata letak responsif 400px dan 900px berjalan tanpa overflow', (
    WidgetTester tester,
  ) async {
    // Uji layar sempit 400x800
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const GenerasiCoffeeCandidateApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Uji layar lebar 900x800 (2 kolom)
    tester.view.physicalSize = const Size(900, 800);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}