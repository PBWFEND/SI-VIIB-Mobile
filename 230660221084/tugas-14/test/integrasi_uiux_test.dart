// Tugas 14 — Automated Integration Flow & Responsive UI/UX Test (Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kumo_mentai_candidate_release/main.dart';

void main() {
  testWidgets(
    'IT-01: Alur lengkap Form -> Daftar -> Detail -> Ubah Status tersinkronisasi',
    (tester) async {
      await tester.pumpWidget(const KumoMentaiApp());

      // 1. Pastikan 3 pesanan awal tampil pada Daftar Pesanan
      expect(find.text('KM-101 • Nabila Putri'), findsOneWidget);

      // 2. Buka halaman Form Pemesanan
      await tester.tap(find.byKey(const Key('fab_buat_pesanan')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('form_nama_pemesan')),
        'Aisyah Triwulandari',
      );
      await tester.enterText(
        find.byKey(const Key('form_nomor_wa')),
        '081234567890',
      );
      await tester.enterText(
        find.byKey(const Key('form_jumlah_porsi')),
        '4',
      );
      await tester.enterText(
        find.byKey(const Key('form_alamat_antar')),
        'Jl. Kartini No. 8, Sumedang',
      );

      final tombolSubmit = find.byKey(const Key('button_submit_form_pesanan'));
      await tester.ensureVisible(tombolSubmit);
      await tester.tap(tombolSubmit);
      await tester.pumpAndSettle();

      // 3. Pesanan baru KM-104 langsung muncul di halaman Daftar tanpa reload manual
      expect(find.text('KM-104 • Aisyah Triwulandari'), findsOneWidget);

      // 4. Buka halaman Detail untuk KM-104 dan ubah status menjadi Diproses
      await tester.tap(find.byKey(const ValueKey('button_detail_KM-104')));
      await tester.pumpAndSettle();

      expect(find.text('Detail Pesanan KM-104'), findsOneWidget);

      final tombolDiproses = find.byKey(const Key('button_status_diproses'));
      await tester.ensureVisible(tombolDiproses);
      await tester.tap(tombolDiproses);
      await tester.pumpAndSettle();

      expect(find.text('Aktif: Diproses'), findsOneWidget);

      // 5. Kembali ke Daftar dan pastikan status KM-104 ikut berubah menjadi Diproses
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(find.text('KM-104 • Aisyah Triwulandari'), findsOneWidget);
      expect(find.text('Diproses'), findsWidgets);
    },
  );

  testWidgets(
    'IT-02: Membedakan keadaan kosong (filter) dan keadaan gagal (error + coba lagi)',
    (tester) async {
      await tester.pumpWidget(const KumoMentaiApp());

      // Uji keadaan kosong saat filter status 'Diantar' (0 item) dipilih
      await tester.tap(find.byKey(const Key('filter_diantar')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('state_daftar_kosong')), findsOneWidget);
      expect(
        find.text('Tidak ada pesanan dengan status "Diantar"'),
        findsOneWidget,
      );

      // Pulihkan filter ke Semua
      await tester.tap(find.byKey(const Key('button_pulihkan_kosong')));
      await tester.pumpAndSettle();
      expect(find.text('KM-101 • Nabila Putri'), findsOneWidget);

      // Uji keadaan gagal (Error State) dan tombol Coba Lagi
      await tester.tap(find.byKey(const Key('button_simulasi_error_daftar')));
      await tester.pumpAndSettle();

      expect(find.text('Gagal Memuat Data Pesanan'), findsOneWidget);
      await tester.tap(find.byKey(const Key('button_coba_lagi_daftar')));
      await tester.pumpAndSettle();

      expect(find.text('KM-101 • Nabila Putri'), findsOneWidget);
    },
  );

  testWidgets(
    'IT-03: Tata letak responsif tanpa overflow pada lebar 400px dan 900px',
    (tester) async {
      // 1. Uji layar sempit 400 x 800
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const KumoMentaiApp());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Ringkasan Dapur & Filter Status'), findsOneWidget);

      // 2. Uji layar lebar 900 x 800 (beralih ke susunan 2 kolom)
      tester.view.physicalSize = const Size(900, 800);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('KM-101 • Nabila Putri'), findsOneWidget);
    },
  );
}