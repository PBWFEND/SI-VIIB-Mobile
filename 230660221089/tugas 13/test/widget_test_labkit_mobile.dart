import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Sesuaikan path import ini dengan lokasi lib/main.dart tugas-12 di project Anda.
// Contoh: import 'package:labkit_mobile/main.dart';
import '../../lib/main.dart';

void main() {
  testWidgets('TC-02: Menampilkan pesan error saat field wajib kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LabKitValidasiApp());

    await tester.tap(find.text('Validasi & Kirim'));
    await tester.pump();

    expect(find.text('Nama pemohon wajib diisi.'), findsOneWidget);
    expect(find.text('Email wajib diisi.'), findsOneWidget);
    expect(find.text('Nama alat wajib diisi.'), findsOneWidget);
  });

  testWidgets('TC-03: Menolak format email yang tidak valid',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LabKitValidasiApp());

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Kampus'),
      'raka@',
    );
    await tester.tap(find.text('Validasi & Kirim'));
    await tester.pump();

    expect(
      find.text('Masukkan format email yang valid (contoh: raka@kampus.ac.id).'),
      findsOneWidget,
    );
  });

  testWidgets('TC-04: Menolak durasi pinjam di luar rentang 1–24 jam',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LabKitValidasiApp());

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Durasi Pinjam (Jam)'),
      '25',
    );
    await tester.tap(find.text('Validasi & Kirim'));
    await tester.pump();

    expect(
      find.text('Durasi harus berupa angka antara 1 sampai 24 jam.'),
      findsOneWidget,
    );
  });

  testWidgets('TC-01: Form valid menampilkan SnackBar konfirmasi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LabKitValidasiApp());

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Pemohon'),
      'Raka Pratama',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Kampus'),
      'raka@kampus.ac.id',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Alat Laboratorium'),
      'Laptop Dell XPS 13',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Durasi Pinjam (Jam)'),
      '2',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Keperluan Peminjaman'),
      'Praktikum Pemrograman Aplikasi Bergerak',
    );

    await tester.tap(find.text('Validasi & Kirim'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));

    expect(
      find.textContaining('Validasi lulus. Pengajuan "Laptop Dell XPS 13"'),
      findsOneWidget,
    );
  });
}