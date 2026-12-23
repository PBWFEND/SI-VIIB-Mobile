import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labkit_mobile/main.dart';
import 'package:labkit_mobile/models/data_pengajuan.dart';
import 'package:labkit_mobile/models/status_pengajuan.dart';
import 'package:labkit_mobile/services/labkit_api_service.dart';

class _FakeDataSource implements LabKitDataSource {
  _FakeDataSource({
    this.gagal = false,
    List<DataPengajuan>? dataAwal,
  }) : data = dataAwal ?? [];

  bool gagal;
  final List<DataPengajuan> data;

  @override
  Future<List<DataPengajuan>> ambilDaftarPengajuanTerintegrasi() async {
    if (gagal) {
      throw Exception('Koneksi simulasi gagal.');
    }
    return List<DataPengajuan>.from(data);
  }

  @override
  Future<DataPengajuan> kirimPengajuanBaru(DataPengajuan pengajuan) async {
    if (gagal) {
      throw Exception('Gagal mengirim pengajuan.');
    }
    return pengajuan.copyWith(id: 'fake-101');
  }
}

void main() {
  testWidgets('menampilkan keadaan gagal lalu pulih saat coba lagi',
      (tester) async {
    final fake = _FakeDataSource(
      gagal: true,
      dataAwal: const [
        DataPengajuan(
          id: '1',
          userId: 1,
          alatId: 1,
          namaAlat: 'Laptop Dell XPS 13',
          namaPemohon: 'Raka',
          emailPemohon: 'raka@kampus.test',
          tanggalPinjam: '30 Desember 2026',
          durasiJam: 2,
          keperluan: 'Praktikum PAB',
          status: StatusPengajuan.menunggu,
        ),
      ],
    );

    await tester.pumpWidget(LabKitApp(dataSource: fake));
    await tester.tap(find.text('Pengajuan'));
    await tester.pumpAndSettle();

    expect(find.text('Gagal Memuat Data'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsOneWidget);

    fake.gagal = false;
    await tester.tap(find.text('Coba Lagi'));
    await tester.pumpAndSettle();

    expect(find.text('Laptop Dell XPS 13'), findsWidgets);
  });

  testWidgets('menampilkan keadaan kosong saat tidak ada pengajuan',
      (tester) async {
    final fake = _FakeDataSource(dataAwal: []);

    await tester.pumpWidget(LabKitApp(dataSource: fake));
    await tester.tap(find.text('Pengajuan'));
    await tester.pumpAndSettle();

    expect(find.text('Belum ada data pengajuan'), findsOneWidget);
  });

  testWidgets('validasi form menolak input kosong', (tester) async {
    final fake = _FakeDataSource(dataAwal: []);

    await tester.pumpWidget(LabKitApp(dataSource: fake));
    await tester.tap(find.text('Ajukan Pinjam'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kirim Pengajuan'));
    await tester.pump();

    expect(find.text('Nama pemohon wajib diisi.'), findsOneWidget);
    expect(find.text('Tanggal peminjaman wajib diisi.'), findsOneWidget);
  });

  testWidgets('responsif tanpa overflow pada lebar 400 dan 900 piksel',
      (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final fake = _FakeDataSource(dataAwal: []);
    await tester.pumpWidget(LabKitApp(dataSource: fake));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(900, 700);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}