import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

// ============================================================================
// 1. MODEL DATA: DataPengajuanApi
// ============================================================================
class DataPengajuanApi {
  const DataPengajuanApi({
    required this.id,
    required this.namaAlat,
    required this.keperluan,
    required this.status,
  });

  final int id;
  final String namaAlat;
  final String keperluan;
  final String status;

  /// Mengonversi Map JSON menjadi objek DataPengajuanApi dengan penanganan null aman
  factory DataPengajuanApi.fromJson(Map<String, dynamic> json) {
    return DataPengajuanApi(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      namaAlat: (json['nama_alat'] ?? json['title'])?.toString() ??
          'Alat Laboratorium',
      keperluan: (json['keperluan'] ?? json['body'])?.toString() ??
          'Keperluan praktikum',
      status: json['status']?.toString() ?? 'Menunggu',
    );
  }

  /// Mengonversi objek DataPengajuanApi menjadi Map JSON untuk dikirim ke server
  Map<String, dynamic> toJson() {
    return {
      'title': namaAlat,
      'body': keperluan,
      'status': status,
      'userId': 1,
    };
  }
}

// ============================================================================
// 2. LAPISAN SERVICE: LabKitApiService (Terpisah dari Widget UI)
// ============================================================================
class LabKitApiService {
  // Ubah URL ini saat ingin memicu simulasi error untuk screenshot-error.png
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  /// HTTP GET: Mengambil daftar pengajuan peminjaman alat dari REST API
  static Future<List<DataPengajuanApi>> ambilDaftarPengajuan() async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> dataJson =
            jsonDecode(response.body) as List<dynamic>;

        return dataJson
            .take(10)
            .map(
              (item) => DataPengajuanApi.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      } else if (response.statusCode == 404) {
        throw Exception('Endpoint data pengajuan tidak ditemukan (HTTP 404).');
      } else {
        throw Exception(
          'Gagal memuat data dari server (HTTP ${response.statusCode}).',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Waktu koneksi habis (timeout). Periksa koneksi internet Anda.',
      );
    } on FormatException {
      throw Exception('Format data JSON dari server tidak valid.');
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }

  /// HTTP POST: Mengirim data pengajuan peminjaman baru ke REST API
  static Future<DataPengajuanApi> kirimPengajuanBaru(
    DataPengajuanApi pengajuanBaru,
  ) async {
    final url = Uri.parse('$baseUrl/posts');

    try {
      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(pengajuanBaru.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> hasilJson =
            jsonDecode(response.body) as Map<String, dynamic>;
        return DataPengajuanApi.fromJson(hasilJson);
      } else {
        throw Exception(
          'Gagal mengirim pengajuan ke server (HTTP ${response.statusCode}).',
        );
      }
    } on TimeoutException {
      throw Exception(
        'Pengiriman data melebihi batas waktu (timeout). Silakan coba lagi.',
      );
    } catch (e) {
      throw Exception('Gagal menghubungi server: $e');
    }
  }
}