import 'package:flutter_test/flutter_test.dart';
import 'package:pab_tugas14/main.dart';

void main() {
  testWidgets('Menampilkan halaman daftar pesanan BSM', (WidgetTester tester) async {
    // 1. Bangun aplikasi
    await tester.pumpWidget(const MyApp());

    // 2. Verifikasi bahwa judul halaman muncul
    expect(find.text('Daftar Pesanan BSM'), findsOneWidget);

    // 3. Verifikasi bahwa salah satu data pesanan muncul
    expect(find.text('Rani'), findsOneWidget);
    expect(find.text('Toko Makmur'), findsOneWidget);
  });
}