
import 'package:flutter_test/flutter_test.dart';
import 'package:faskampus/main.dart';

void main() {
  testWidgets('Halaman utama FasKampus berhasil ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FasKampusApp());
    await tester.pumpAndSettle();

    // Memastikan halaman utama tampil.
    expect(find.text('FasKampus'), findsWidgets);
    expect(find.text('Selamat Datang di'), findsOneWidget);

    // Memastikan daftar fasilitas ditampilkan.
    expect(find.text('Aula Kampus'), findsOneWidget);
    expect(find.text('Ruang Kelas'), findsOneWidget);
    expect(find.text('Laboratorium'), findsOneWidget);
  });

  testWidgets('Tombol pengajuan membuka Form Peminjaman',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FasKampusApp());
    await tester.pumpAndSettle();

    // Mencari tombol pengajuan.
    final tombolPengajuan = find.text('Ajukan Peminjaman');

    // Menggulir sampai tombol terlihat.
    await tester.ensureVisible(tombolPengajuan);
    await tester.tap(tombolPengajuan);
    await tester.pumpAndSettle();

    // Memastikan halaman form berhasil dibuka.
    expect(find.text('Form Peminjaman'), findsOneWidget);
    expect(
      find.text('Ajukan Peminjaman Fasilitas'),
      findsOneWidget,
    );

    // Memastikan kolom form tersedia.
    expect(find.text('Pilih Fasilitas'), findsOneWidget);
    expect(find.text('Tanggal Peminjaman'), findsOneWidget);
    expect(find.text('Jam Mulai'), findsOneWidget);
    expect(find.text('Jam Selesai'), findsOneWidget);
    expect(find.text('Tujuan Peminjaman'), findsOneWidget);
  });
}