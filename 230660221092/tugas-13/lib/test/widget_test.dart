import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/main.dart';

void main() {
  group('Unit Test Validator Pengajuan LabKit', () {
    test('menolak nama kosong dan menerima nama valid', () {
      expect(PengajuanValidator.validasiNama(''), 'Nama pemohon wajib diisi');
      expect(PengajuanValidator.validasiNama('Cecilia Erisca'), isNull);
    });

    test('menolak format email salah dan durasi di luar 1-8 jam', () {
      expect(
        PengajuanValidator.validasiEmail('cecilia.unsap'),
        'Format email tidak valid',
      );
      expect(
        PengajuanValidator.validasiDurasi('10'),
        'Durasi harus antara 1 hingga 8 jam',
      );
      expect(PengajuanValidator.validasiDurasi('2'), isNull);
    });
  });

  group('Widget Test Halaman Pengajuan LabKit', () {
    testWidgets('menampilkan pesan validasi saat field wajib kosong',
        (tester) async {
      await tester.pumpWidget(const LabKitTestingApp());

      expect(
        find.text('Belum ada pengajuan peminjaman alat.'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump();

      expect(find.text('Nama pemohon wajib diisi'), findsOneWidget);
      expect(find.text('Email wajib diisi'), findsOneWidget);
      expect(find.text('Nama alat wajib diisi'), findsOneWidget);
      expect(find.text('Durasi peminjaman wajib diisi'), findsOneWidget);
    });

    testWidgets(
        'menyimpan satu data dan mencegah duplikasi saat tombol ditekan dua kali cepat',
        (tester) async {
      await tester.pumpWidget(const LabKitTestingApp());

      await tester.enterText(
        find.byKey(const Key('input_nama')),
        'Cecilia Erisca',
      );
      await tester.enterText(
        find.byKey(const Key('input_email')),
        'cecilia@student.unsap.ac.id',
      );
      await tester.enterText(
        find.byKey(const Key('input_alat')),
        'Laptop Dell XPS 13',
      );
      await tester.enterText(find.byKey(const Key('input_durasi')), '2');

      // Ketuk tombol simpan dua kali secara beruntun saat proses 500 ms berlangsung
      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.byKey(const Key('tombol_simpan')));

      // Tunggu hingga simulasi penyimpanan 500 ms selesai
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('Daftar Pengajuan (1)'), findsOneWidget);
      expect(find.text('Laptop Dell XPS 13 (2 jam)'), findsOneWidget);
    });

    testWidgets('menampilkan pesan error saat terjadi kegagalan penyimpanan',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: HalamanPengajuanLabKit(simulasiErrorSimpan: true),
        ),
      );

      await tester.enterText(
        find.byKey(const Key('input_nama')),
        'Cecilia Erisca',
      );
      await tester.enterText(
        find.byKey(const Key('input_email')),
        'cecilia@student.unsap.ac.id',
      );
      await tester.enterText(
        find.byKey(const Key('input_alat')),
        'Router Mikrotik',
      );
      await tester.enterText(find.byKey(const Key('input_durasi')), '3');

      await tester.tap(find.byKey(const Key('tombol_simpan')));
      await tester.pump(const Duration(milliseconds: 600));

      expect(
        find.text(
          'Gagal menyimpan pengajuan ke server. Silakan periksa koneksi dan coba lagi.',
        ),
        findsOneWidget,
      );
      expect(find.text('Daftar Pengajuan (0)'), findsOneWidget);
    });
  });
}