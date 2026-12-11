import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:titip_beli/main.dart';
import 'package:titip_beli/services/jastip_repository.dart';

void main() {
  testWidgets(
    'TC-01: Menampilkan ringkasan rekap modal, estimasi laba, dan 4 pesanan awal',
    (tester) async {
      await tester.pumpWidget(const AplikasiTitipBeliApp());
      await tester.pumpAndSettle();

      expect(
        find.text('Ringkasan Rekap Pre-Order (4 Pesanan)'),
        findsOneWidget,
      );
      expect(find.textContaining('Bolen Pisang Lilit'), findsOneWidget);
      expect(find.textContaining('Sunscreen Gel SPF 50'), findsOneWidget);
    },
  );

  testWidgets(
    'TC-02: Menyaring pesanan berdasarkan status barang dan pencarian nama',
    (tester) async {
      await tester.pumpWidget(const AplikasiTitipBeliApp());
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(ChoiceChip, 'Diserahkan'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Kopi Susu Botol'), findsOneWidget);
      expect(find.textContaining('Bolen Pisang Lilit'), findsNothing);

      await tester.tap(find.widgetWithText(ChoiceChip, 'Semua'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('field_cari_pesanan')),
        'Nadia',
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('Bolen Pisang Lilit'), findsOneWidget);
      expect(find.textContaining('Kopi Susu Botol'), findsNothing);
    },
  );

  testWidgets(
    'TC-03: Menambah pesanan baru valid dan memperbarui rekap jumlah pesanan',
    (tester) async {
      await tester.pumpWidget(const AplikasiTitipBeliApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('btn_tambah_pesanan')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('input_nama_pemesan')),
        'Aulia Rahma',
      );
      await tester.enterText(
        find.byKey(const Key('input_kontak')),
        '081234567899',
      );
      await tester.enterText(
        find.byKey(const Key('input_nama_barang')),
        'Brownies Panggang Almond',
      );
      await tester.enterText(find.byKey(const Key('input_jumlah')), '2');
      await tester.enterText(
        find.byKey(const Key('input_harga_modal')),
        '50000',
      );
      await tester.enterText(
        find.byKey(const Key('input_harga_jual')),
        '60000',
      );

      await tester.ensureVisible(find.byKey(const Key('btn_simpan_pesanan')));
      await tester.tap(find.byKey(const Key('btn_simpan_pesanan')));
      await tester.pumpAndSettle();

      expect(
        find.text('Ringkasan Rekap Pre-Order (5 Pesanan)'),
        findsOneWidget,
      );
      expect(find.textContaining('Brownies Panggang Almond'), findsOneWidget);
    },
  );

  testWidgets(
    'TC-04: Validasi form menolak input kosong dan harga jual di bawah modal',
    (tester) async {
      await tester.pumpWidget(const AplikasiTitipBeliApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('btn_tambah_pesanan')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('input_harga_modal')),
        '50000',
      );
      await tester.enterText(
        find.byKey(const Key('input_harga_jual')),
        '40000',
      );

      await tester.ensureVisible(find.byKey(const Key('btn_simpan_pesanan')));
      await tester.tap(find.byKey(const Key('btn_simpan_pesanan')));
      await tester.pump();

      expect(find.text('Nama pemesan wajib diisi.'), findsOneWidget);
      expect(
        find.text('Harga jual tidak boleh lebih rendah dari harga modal.'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'TC-05: Keadaan kosong dan keadaan gagal menampilkan tombol pemulihan',
    (tester) async {
      final repoKosong = JastipRepository(muatDataAwal: false);
      await tester.pumpWidget(
        AplikasiTitipBeliApp(repositoryKustom: repoKosong),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Belum ada pesanan jastip yang tercatat pada sesi ini.'),
        findsOneWidget,
      );

      repoKosong.simulasiGagalMuat = true;
      await tester.tap(find.byKey(const Key('btn_muat_ulang')));
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Gagal memuat data rekap pre-order'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('btn_coba_lagi')), findsOneWidget);
    },
  );

  testWidgets(
    'TC-06: Tata letak responsif 400 px (1 kolom) dan 900 px (2 kolom)',
    (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const AplikasiTitipBeliApp());
      await tester.pumpAndSettle();

      expect(find.text('Detail Pesanan JST-101'), findsNothing);

      tester.view.physicalSize = const Size(900, 800);
      await tester.pumpAndSettle();

      expect(find.text('Detail Pesanan JST-101'), findsOneWidget);
    },
  );
}
