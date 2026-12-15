import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CatatanApi {
  final int id;
  final int userId;
  final String judul;
  final String isi;

  const CatatanApi({required this.id, required this.userId, required this.judul, required this.isi});

  factory CatatanApi.fromJson(Map<String, dynamic> json) => CatatanApi(
    id: (json['id'] as num?)?.toInt() ?? 0,
    userId: (json['userId'] as num?)?.toInt() ?? 0,
    judul: json['title'] as String? ?? '(Tanpa judul)',
    isi: json['body'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'userId': userId, 'title': judul, 'body': isi,
  };
}

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);
  @override
  String toString() => message;
}

class CatatanApiService {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const _timeout = Duration(seconds: 15);
  final http.Client _client;
  CatatanApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<CatatanApi>> ambilDaftarCatatan() async {
    try {
      final response = await _client.get(
        Uri.parse('$_baseUrl/posts?_limit=10'),
        headers: const {'Accept': 'application/json'},
      ).timeout(_timeout);
      if (response.statusCode != 200) {
        throw ApiException('Gagal mengambil data. HTTP ${response.statusCode}.');
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! List) throw const ApiException('Format data server tidak sesuai.');
      return decoded.whereType<Map<String, dynamic>>()
          .map(CatatanApi.fromJson).toList();
    } on TimeoutException {
      throw const ApiException('Permintaan timeout. Periksa koneksi internet.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung ke server.');
    } on FormatException {
      throw const ApiException('Respons server bukan JSON yang valid.');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Kesalahan saat mengambil data: $e');
    }
  }

  Future<CatatanApi> tambahCatatan({required String judul, required String isi}) async {
    try {
      final response = await _client.post(
        Uri.parse('$_baseUrl/posts'),
        headers: const {
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
        body: jsonEncode({'userId': 1, 'title': judul, 'body': isi}),
      ).timeout(_timeout);
      if (response.statusCode != 201 && response.statusCode != 200) {
        throw ApiException('Gagal mengirim data. HTTP ${response.statusCode}.');
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('Respons penambahan data tidak valid.');
      }
      return CatatanApi.fromJson(decoded);
    } on TimeoutException {
      throw const ApiException('Pengiriman timeout. Periksa koneksi internet.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat mengirim data ke server.');
    } on FormatException {
      throw const ApiException('Respons server bukan JSON yang valid.');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Kesalahan saat mengirim data: $e');
    }
  }

  void dispose() => _client.close();
}
