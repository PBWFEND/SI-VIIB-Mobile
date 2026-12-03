import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sipora/halaman-utama.dart';

Future<void> aturUkuranLayarMobile(WidgetTester tester) async {
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1;

  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  // Test 1: Menampilkan halaman utama SIPORA
  testWidgets('SIPORA menampilkan halaman utama', (WidgetTester tester) async {
    await aturUkuranLayarMobile(tester);

    await tester.pumpWidget(const MaterialApp(home: HalamanUtama()));

    expect(find.text('Intan Kartika'), findsOneWidget);
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Pengajuan'), findsOneWidget);
    expect(find.text('Akun'), findsOneWidget);

    expect(find.text('Urus Surat Akademik\nLebih Mudah'), findsOneWidget);
    expect(find.text('Ringkasan Pengajuan'), findsOneWidget);
    expect(find.text('Total Pengajuan'), findsOneWidget);
  });

  // Test 2: Navigasi ke halaman Pengajuan
  testWidgets('Navigasi ke halaman Pengajuan', (WidgetTester tester) async {
    await aturUkuranLayarMobile(tester);

    await tester.pumpWidget(const MaterialApp(home: HalamanUtama()));

    final navigasi = find.byType(NavigationBar);

    expect(navigasi, findsOneWidget);

    final tujuanPengajuan = find.descendant(
      of: navigasi,
      matching: find.text('Pengajuan'),
    );

    expect(tujuanPengajuan, findsOneWidget);

    await tester.tap(tujuanPengajuan);
    await tester.pumpAndSettle();

    expect(tester.widget<NavigationBar>(navigasi).selectedIndex, 1);
  });

  // Test 3: Navigasi ke halaman Akun
  testWidgets('Navigasi ke halaman Akun', (WidgetTester tester) async {
    await aturUkuranLayarMobile(tester);

    await tester.pumpWidget(const MaterialApp(home: HalamanUtama()));

    final navigasi = find.byType(NavigationBar);

    expect(navigasi, findsOneWidget);

    final tujuanAkun = find.descendant(
      of: navigasi,
      matching: find.text('Akun'),
    );

    expect(tujuanAkun, findsOneWidget);

    await tester.tap(tujuanAkun);
    await tester.pumpAndSettle();

    expect(tester.widget<NavigationBar>(navigasi).selectedIndex, 2);
  });

  // Test 4: Kembali ke halaman Beranda
  testWidgets('Navigasi kembali ke halaman Beranda', (
    WidgetTester tester,
  ) async {
    await aturUkuranLayarMobile(tester);

    await tester.pumpWidget(const MaterialApp(home: HalamanUtama()));

    final navigasi = find.byType(NavigationBar);

    expect(navigasi, findsOneWidget);

    // Berpindah ke halaman Akun
    final tujuanAkun = find.descendant(
      of: navigasi,
      matching: find.text('Akun'),
    );

    await tester.tap(tujuanAkun);
    await tester.pumpAndSettle();

    expect(tester.widget<NavigationBar>(navigasi).selectedIndex, 2);

    // Kembali ke halaman Beranda
    final tujuanBeranda = find.descendant(
      of: navigasi,
      matching: find.text('Beranda'),
    );

    await tester.tap(tujuanBeranda);
    await tester.pumpAndSettle();

    expect(tester.widget<NavigationBar>(navigasi).selectedIndex, 0);
  });
}
