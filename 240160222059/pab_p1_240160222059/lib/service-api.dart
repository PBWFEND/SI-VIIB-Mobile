// Bantuan: Gemini — lapisan Service REST API (GET & POST) untuk Generasi Coffee dengan parsing JSON dan error handling
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

// ============================================================================
// MODEL DATA: DataPesananApi (Deserialisasi fromJson & Serialisasi toJson)
// ============================================================================
class DataPesananApi {
  const DataPesananApi({
    required this.id,
    required this.namaPemesan,
    required this.detailPesanan,
    required this.status,
  });

  final int id;
  final String namaPemesan;
  final String detailPesanan;
  final String status;

  /// Mengonversi Map JSON dari server menjadi objek DataPesananApi secara aman
  factory DataPesananApi.fromJson(Map<String, dynamic> json) {
    return DataPesananApi(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse('${json['id'] ?? 0}') ?? 0,
      namaPemesan: json['title'] as String? ?? 'Pelanggan Generasi Coffee',
      detailPesanan: json['body'] as String? ?? 'Kopi Susu Gula Aren (Ice)',
      status: json['status'] as String? ?? 'Menunggu Konfirmasi',
    );
  }

  /// Mengonversi objek DataPesananApi menjadi Map JSON untuk dikirim via POST
  Map<String, dynamic> toJson() {
    return {
      'title': namaPemesan,
      'body': detailPesanan,
      'status': status,
      'userId': 1,
    };
  }
}

// ============================================================================
// LAPISAN SERVICE: Mengisolasi Seluruh Interaksi HTTP (GET & POST)
// ============================================================================
class GenerasiCoffeeApiService {
  // Ubah URL ini menjadi salah (misal tambah '-salah') saat mengambil screenshot-error.png
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/endpoinesalah';

  /// HTTP GET: Mengambil daftar antrean pesanan dari server REST API
  static Future<List<DataPesananApi>> ambilDaftarPesanan() async {
    final Uri url = Uri.parse('$baseUrl/posts');

    try {
      final http.Response response = await http
          .get(url)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> dataMentah =
            jsonDecode(response.body) as List<dynamic>;

        // Ambil 8 data pertama dan petakan ke model DataPesananApi
        return dataMentah.take(8).map((dynamic item) {
          final Map<String, dynamic> mapItem = item as Map<String, dynamic>;
          final DataPesananApi parsed = DataPesananApi.fromJson(mapItem);
          // Simulasi variasi status antrean agar informatif di UI
          final String statusSimulasi = parsed.id % 3 == 0
              ? 'Siap Diambil'
              : parsed.id % 2 == 0
                  ? 'Sedang Diracik'
                  : 'Menunggu Konfirmasi';

          return DataPesananApi(
            id: parsed.id,
            namaPemesan: 'Pesanan #${parsed.id} — ${parsed.namaPemesan}',
            detailPesanan: parsed.detailPesanan.replaceAll('\n', ' '),
            status: statusSimulasi,
          );
        }).toList();
      } else if (response.statusCode == 404) {
        throw Exception('Endpoint pesanan tidak ditemukan (HTTP 404).');
      } else {
        throw Exception(
          'Server mengembalikan kode error: HTTP ${response.statusCode}.',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Waktu koneksi habis (timeout 10 detik). Periksa jaringan internet Anda.',
      );
    } on FormatException {
      throw Exception('Format data JSON dari server tidak valid.');
    } catch (e) {
      throw Exception('Gagal terhubung ke server REST API: $e');
    }
  }

  /// HTTP POST: Mengirim pesanan kopi baru ke server REST API
  static Future<DataPesananApi> kirimPesananBaru({
    required String namaPemesan,
    required String detailPesanan,
  }) async {
    final Uri url = Uri.parse('$baseUrl/posts');

    final DataPesananApi payloadModel = DataPesananApi(
      id: 0,
      namaPemesan: namaPemesan,
      detailPesanan: detailPesanan,
      status: 'Menunggu Konfirmasi',
    );

    try {
      final http.Response response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(payloadModel.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> hasilJson =
            jsonDecode(response.body) as Map<String, dynamic>;
        final DataPesananApi dibuat = DataPesananApi.fromJson(hasilJson);

        return DataPesananApi(
          id: dibuat.id,
          namaPemesan: 'Pesanan #${dibuat.id} — $namaPemesan',
          detailPesanan: detailPesanan,
          status: 'Menunggu Konfirmasi',
        );
      } else {
        throw Exception(
          'Gagal mengirim pesanan ke server (HTTP ${response.statusCode}).',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Pengiriman pesanan melebihi batas waktu (timeout). Silakan coba lagi.',
      );
    } catch (e) {
      throw Exception('Terjadi kesalahan saat mengirim pesanan: $e');
    }
  }
}