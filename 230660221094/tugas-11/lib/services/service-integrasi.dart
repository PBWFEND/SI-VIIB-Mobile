
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/data-buku.dart';
import '../models/data-pengguna.dart';

class DataBukuDenganPengguna {
  final DataBuku buku;
  final DataPengguna? pengguna;

  const DataBukuDenganPengguna({
    required this.buku,
    required this.pengguna,
  });
}

class ServiceIntegrasi {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Mengambil data buku simulasi dari endpoint /posts
  Future<List<DataBuku>> getDaftarBuku() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data buku: ${response.statusCode}');
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => DataBuku.fromJson(item))
          .toList();
    } on TimeoutException {
      throw Exception('Permintaan data buku terlalu lama.');
    } on FormatException {
      throw Exception('Format data buku tidak valid.');
    } catch (e) {
      throw Exception('Terjadi kesalahan mengambil data buku: $e');
    }
  }

  // Mengambil data pengguna dari endpoint /users
  Future<List<DataPengguna>> getDaftarPengguna() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/users'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data pengguna: ${response.statusCode}');
      }

      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => DataPengguna.fromJson(item))
          .toList();
    } on TimeoutException {
      throw Exception('Permintaan data pengguna terlalu lama.');
    } on FormatException {
      throw Exception('Format data pengguna tidak valid.');
    } catch (e) {
      throw Exception('Terjadi kesalahan mengambil data pengguna: $e');
    }
  }

  // Menggabungkan data buku dan pengguna
  Future<List<DataBukuDenganPengguna>> getDataTerintegrasi() async {
    try {
      final hasil = await Future.wait([
        getDaftarBuku(),
        getDaftarPengguna(),
      ]);

      final daftarBuku = hasil[0] as List<DataBuku>;
      final daftarPengguna = hasil[1] as List<DataPengguna>;

      return daftarBuku.map((buku) {
        DataPengguna? pengguna;

        for (final user in daftarPengguna) {
          if (user.id == buku.userId) {
            pengguna = user;
            break;
          }
        }

        return DataBukuDenganPengguna(
          buku: buku,
          pengguna: pengguna,
        );
      }).toList();
    } catch (e) {
      throw Exception('Gagal mengintegrasikan data: $e');
    }
  }
}
