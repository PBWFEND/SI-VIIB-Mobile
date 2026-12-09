// Tugas 9 — Integrasi REST API (Lapisan Model & Service)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Model data pesanan dimsum mentai dari/ke REST API.
class DataPesananApi {
  const DataPesananApi({
    required this.id,
    required this.namaPemesan,
    required this.namaMenu,
    required this.varianSausPedas,
    required this.jumlahPorsi,
    required this.totalHarga,
    required this.statusPesanan,
  });

  final int id;
  final String namaPemesan;
  final String namaMenu;
  final String varianSausPedas;
  final int jumlahPorsi;
  final int totalHarga;
  final String statusPesanan;

  /// Deserialisasi Map JSON dari server menjadi objek DataPesananApi yang type-safe.
  factory DataPesananApi.fromJson(Map<String, dynamic> json) {
    final userId = (json['userId'] as num?)?.toInt() ?? 1;
    final porsi = (json['jumlahPorsi'] as num?)?.toInt() ?? 1;

    return DataPesananApi(
      id: (json['id'] as num?)?.toInt() ?? 0,
      namaPemesan:
          json['namaPemesan'] as String? ?? 'Pelanggan Kumo #$userId',
      namaMenu: json['namaMenu'] as String? ??
          (json['title'] as String? ?? 'Dimsum Ayam Mentai (6 pcs)'),
      varianSausPedas:
          json['varianSausPedas'] as String? ?? 'Mentai Original, Pedas Level 1',
      jumlahPorsi: porsi,
      totalHarga: (json['totalHarga'] as num?)?.toInt() ?? (porsi * 25000),
      statusPesanan:
          json['statusPesanan'] as String? ?? 'Menunggu Konfirmasi',
    );
  }

  /// Serialisasi objek DataPesananApi menjadi Map JSON untuk dikirim lewat HTTP POST.
  Map<String, dynamic> toJson() {
    return {
      'title': namaMenu,
      'body': '$namaPemesan - $varianSausPedas ($jumlahPorsi porsi)',
      'userId': 1,
      'namaPemesan': namaPemesan,
      'namaMenu': namaMenu,
      'varianSausPedas': varianSausPedas,
      'jumlahPorsi': jumlahPorsi,
      'totalHarga': totalHarga,
      'statusPesanan': statusPesanan,
    };
  }

  @override
  String toString() =>
      'PesananAPI #$id: $namaMenu ($jumlahPorsi porsi) - $namaPemesan [$statusPesanan]';
}

/// Lapisan Service — mengisolasi seluruh interaksi HTTP GET dan POST dari UI.
class KumoMentaiApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _batasWaktu = Duration(seconds: 10);

  /// Mengambil daftar pesanan dari REST API menggunakan HTTP GET.
  static Future<List<DataPesananApi>> ambilDaftarPesanan() async {
    final url = Uri.parse('$_baseUrl/posts?_limit=8');

    try {
      final response = await http.get(url).timeout(_batasWaktu);

      if (response.statusCode == 200) {
        final List<dynamic> dataMentah =
            jsonDecode(response.body) as List<dynamic>;
        return dataMentah
            .map((item) => DataPesananApi.fromJson(item as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == 404) {
        throw Exception('Endpoint pesanan tidak ditemukan di server (HTTP 404).');
      } else {
        throw Exception(
          'Server gagal memuat data pesanan (HTTP ${response.statusCode}).',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Waktu tunggu koneksi habis (timeout 10 detik). Periksa jaringan internet Anda.',
      );
    } on http.ClientException catch (e) {
      throw Exception(
        'Gagal terhubung ke server REST API: ${e.message}',
      );
    } catch (e) {
      throw Exception('Terjadi kesalahan saat memuat data: $e');
    }
  }

  /// Mengirim pesanan baru ke REST API menggunakan HTTP POST dengan payload JSON.
  static Future<DataPesananApi> kirimPesananBaru(
    DataPesananApi pesananBaru,
  ) async {
    final url = Uri.parse('$_baseUrl/posts');

    try {
      final response = await http
          .post(
            url,
            headers: const {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(pesananBaru.toJson()),
          )
          .timeout(_batasWaktu);

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> jsonBalasan =
            jsonDecode(response.body) as Map<String, dynamic>;
        return DataPesananApi.fromJson(jsonBalasan);
      } else {
        throw Exception(
          'Gagal mengirim pesanan baru ke server (HTTP ${response.statusCode}).',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Waktu tunggu pengiriman habis (timeout 10 detik). Silakan coba lagi.',
      );
    } on http.ClientException catch (e) {
      throw Exception(
        'Koneksi jaringan terputus saat mengirim pesanan: ${e.message}',
      );
    } catch (e) {
      throw Exception('Terjadi kesalahan saat mengirim pesanan: $e');
    }
  }
}