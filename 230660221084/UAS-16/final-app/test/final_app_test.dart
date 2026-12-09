// UAS Pertemuan 16 — Automated Final Verification Test (Kumo Mentai v1.0.0)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kumo_mentai_final_app/main.dart';
import 'package:kumo_mentai_final_app/validators/pesanan_validator.dart';

void main() {
  test('UT-01: Validator menolak input kosong, nomor WA salah, dan file non-gambar', () {
    expect(
      PesananValidator.validasiNamaPemesan(''),
      'Nama pemesan wajib diisi.',
    );
    expect(
      PesananValidator.validasiNomorWhatsApp('12345'),
      'Format nomor WhatsApp tidak valid (contoh: 081234567890).',
    );
    expect(
      PesananValidator.validasiLampiranFoto(
        namaFile: 'dokumen.pdf',
        ukuranBytes: 500 * 1024,
      ),
      'Format berkas harus JPG, JPEG, PNG, atau WEBP.',
    );
  });

  testWidgets(
    'IT-01: Pencarian pesanan berdasarkan nama atau kode KM bekerja secara real-time',
    (tester) async {
      await tester.pumpWidget(const KumoMentaiFinalApp());

      await tester.enterText(
        find.byKey(const Key('field_cari_pesanan')),
        'Rizky',
      );
      await tester.pumpAndSettle();

      expect(find.text('KM-102 • Rizky Pratama'), findsOneWidget);
      expect(find.text('KM-101 • Nabila Putri'), findsNothing);

      await tester.tap(find.byKey(const Key('button_hapus_pencarian')));
      await tester.pumpAndSettle();

      expect(find.text('KM-101 • Nabila Putri'), findsOneWidget);
    },
  );

  testWidgets(
    'IT-02: Alur Form -> Daftar -> Detail -> Dialog Konfirmasi Selesai tersinkronisasi',
    (tester) async {
      await tester.pumpWidget(const KumoMentaiFinalApp());

      // Buka Form Tambah Pesanan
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
        '3',
      );
      await tester.enterText(
        find.byKey(const Key('form_alamat_antar')),
        'Jl. Kartini No. 8, Sumedang',
      );

      final tombolSubmit = find.byKey(const Key('button_submit_form_pesanan'));
      await tester.ensureVisible(tombolSubmit);
      await tester.tap(tombolSubmit);
      await tester.pumpAndSettle();

      // Verifikasi KM-104 muncul di Daftar
      expect(find.text('KM-104 • Aisyah Triwulandari'), findsOneWidget);

      // Buka Detail KM-104 dan tekan Ubah ke Selesai -> muncul dialog konfirmasi
      await tester.tap(find.byKey(const ValueKey('button_detail_KM-104')));
      await tester.pumpAndSettle();

      final tombolSelesai = find.byKey(const Key('button_status_selesai'));
      await tester.ensureVisible(tombolSelesai);
      await tester.tap(tombolSelesai);
      await tester.pumpAndSettle();

      expect(find.text('Konfirmasi Pesanan Selesai'), findsOneWidget);
      await tester.tap(find.byKey(const Key('button_ya_konfirmasi_selesai')));
      await tester.pumpAndSettle();

      expect(find.text('Aktif: Selesai'), findsOneWidget);

      // Kembali ke Daftar dan pastikan status KM-104 ikut menjadi Selesai
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(find.text('KM-104 • Aisyah Triwulandari'), findsOneWidget);
      expect(find.text('Selesai'), findsWidgets);
    },
  );

  testWidgets(
    'IT-03: Keadaan kosong (Empty State) dan keadaan gagal (Error State) tampil terpisah',
    (tester) async {
      await tester.pumpWidget(const KumoMentaiFinalApp());

      await tester.tap(find.byKey(const Key('filter_diantar')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('state_daftar_kosong')), findsOneWidget);

      await tester.tap(find.byKey(const Key('button_pulihkan_kosong')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('button_simulasi_error_daftar')));
      await tester.pumpAndSettle();
      expect(find.text('Gagal Memuat Data Pesanan'), findsOneWidget);

      await tester.tap(find.byKey(const Key('button_coba_lagi_daftar')));
      await tester.pumpAndSettle();
      expect(find.text('KM-101 • Nabila Putri'), findsOneWidget);
    },
  );

  testWidgets(
    'IT-04: Tata letak responsif tanpa overflow pada lebar 400px dan 900px',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const KumoMentaiFinalApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      tester.view.physicalSize = const Size(900, 800);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}