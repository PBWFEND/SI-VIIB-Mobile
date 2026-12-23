// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';
import 'package:sipuskam/models/data-buku.dart';
import 'package:sipuskam/models/data-pengguna.dart';

void main() {
  test('DataBuku berhasil dibuat dari JSON', () {
    final buku = DataBuku.fromJson({
      'id': 1,
      'title': 'Pemrograman Flutter',
      'body': 'Belajar Flutter dan Dart',
      'userId': 1,
    });

    expect(buku.id, '1');
    expect(buku.judul, 'Pemrograman Flutter');
    expect(buku.userId, 1);
  });

  test('DataPengguna berhasil dibuat dari JSON', () {
    final pengguna = DataPengguna.fromJson({
      'id': 1,
      'name': 'Leanne Graham',
      'email': 'leanne@example.com',
    });

    expect(pengguna.id, 1);
    expect(pengguna.nama, 'Leanne Graham');
    expect(pengguna.email, 'leanne@example.com');
  });
}
