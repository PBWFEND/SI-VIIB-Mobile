import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:apk_catatan_tugas_13/main.dart';

void main() {
  Future<void> openForm(WidgetTester t) async {
    await t.pumpWidget(const CatatanApp());
    await t.tap(find.byKey(const Key('add-note-button')));
    await t.pumpAndSettle();
  }
  Future<void> fill(WidgetTester t, {String title = 'Catatan Uji',
      String body = 'Isi catatan untuk pengujian', String email = ''}) async {
    await t.enterText(find.byKey(const Key('title-field')), title);
    await t.enterText(find.byKey(const Key('body-field')), body);
    await t.enterText(find.byKey(const Key('email-field')), email);
  }

  testWidgets('TC-01 kondisi daftar kosong', (t) async {
    await t.pumpWidget(const CatatanApp());
    expect(find.text('Belum ada catatan'), findsOneWidget);
  });
  testWidgets('TC-02 simpan catatan valid', (t) async {
    await openForm(t); await fill(t);
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Catatan Uji'), findsOneWidget);
    expect(find.text('Catatan berhasil disimpan'), findsOneWidget);
  });
  testWidgets('TC-03 judul kosong ditolak', (t) async {
    await openForm(t); await fill(t, title: '');
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Judul wajib diisi'), findsOneWidget);
  });
  testWidgets('TC-04 judul hanya spasi ditolak (regresi)', (t) async {
    await openForm(t); await fill(t, title: '     ');
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(find.text('Tambah Catatan'), findsOneWidget);
  });
  testWidgets('TC-05 isi terlalu pendek ditolak', (t) async {
    await openForm(t); await fill(t, body: 'abc');
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Isi minimal 5 karakter'), findsOneWidget);
  });
  testWidgets('TC-06 email dengan format salah ditolak', (t) async {
    await openForm(t); await fill(t, email: 'bukan-email');
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Format email tidak valid'), findsOneWidget);
  });
  testWidgets('TC-07 email opsional boleh kosong', (t) async {
    await openForm(t); await fill(t);
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Catatan Uji'), findsOneWidget);
  });
  testWidgets('TC-08 error penyimpanan menampilkan pesan', (t) async {
    await openForm(t); await fill(t, title: 'GAGAL SIMPAN');
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    expect(find.text('Gagal menyimpan catatan'), findsOneWidget);
    expect(find.text('Tambah Catatan'), findsOneWidget);
  });
  testWidgets('TC-09 catatan dapat dihapus', (t) async {
    await openForm(t); await fill(t);
    await t.tap(find.byKey(const Key('save-button'))); await t.pumpAndSettle();
    await t.tap(find.byTooltip('Hapus Catatan Uji')); await t.pumpAndSettle();
    expect(find.text('Catatan Uji'), findsNothing);
    expect(find.text('Belum ada catatan'), findsOneWidget);
  });
}
