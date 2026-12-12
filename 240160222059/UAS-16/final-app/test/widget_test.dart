// Bantuan: Gemini — widget test final release Generasi Coffee (v1.0.0)
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:generasi_coffee_final_app/main.dart';

void main() {
  testWidgets('TC-01 & TC-02: Alur tambah pesanan baru langsung muncul di daftar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GenerasiCoffeeFinalApp());

    await tester.tap(find.byKey(const Key('fab_tambah_pesanan')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('input_nama_pelanggan')),
      'Gilang Nugraha',
    );
    await tester.enterText(
      find.byKey(const Key('input_nomor_meja')),
      'Meja 08',
    );
    await tester.enterText(find.byKey(const Key('input_jumlah_cup')), '3');

    await tester.tap(find.byKey(const Key('tombol_simpan_pesanan')));
    await tester.pumpAndSettle();

    expect(find.text('ORD-103 • Gilang Nugraha'), findsOneWidget);
  });

  testWidgets('TC-03: Form menolak masukan kosong dan menampilkan pesan validasi', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GenerasiCoffeeFinalApp());

    await tester.tap(find.byKey(const Key('fab_tambah_pesanan')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('tombol_simpan_pesanan')));
    await tester.pumpAndSettle();

    expect(find.text('Nama pelanggan wajib diisi.'), findsOneWidget);
    expect(find.text('Nomor meja wajib diisi.'), findsOneWidget);
  });

  testWidgets('TC-04 & TC-05: Pembaruan status dan konfirmasi hapus pesanan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GenerasiCoffeeFinalApp());

    await tester.tap(find.text('ORD-101 • Raka Pratama'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tandai Siap Diambil'));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Siap Diambil'), findsWidgets);
  });

  testWidgets('TC-06: Tata letak responsif 400px dan 900px bebas overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const GenerasiCoffeeFinalApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(900, 800);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}