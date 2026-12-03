import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'models/pengajuan.dart';

/// Exception khusus untuk kesalahan komunikasi REST API.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Service untuk mengambil dan mengirim data pengajuan SIPORA.
class PengajuanApiService {
  static const String _baseUrl = 'https://api.restful-api.dev';
  static const String _namaKoleksi = 'pengajuan-sipora';

  /// API key dibaca saat aplikasi dijalankan.
  ///
  /// Jalankan dengan:
  /// flutter run -d chrome --dart-define=SIPORA_API_KEY=API_KEY_KAMU
  ///
  /// Catatan: API key yang ditanam dalam aplikasi Flutter
  /// tidak dapat dianggap sebagai rahasia untuk produksi.
  static const String _apiKey = String.fromEnvironment('SIPORA_API_KEY');

  static const Duration _timeout = Duration(seconds: 15);

  Uri get _endpoint => Uri.parse('$_baseUrl/collections/$_namaKoleksi/objects');

  /// Endpoint untuk mengakses satu pengajuan berdasarkan ID.
  Uri _endpointById(String id) {
    return Uri.parse(
      '$_baseUrl/collections/$_namaKoleksi/objects/${Uri.encodeComponent(id)}',
    );
  }

  Map<String, String> get _headers => {
    'Accept': 'application/json',
    'Content-Type': 'application/json; charset=UTF-8',
    'x-api-key': _apiKey,
  };

  /// Memastikan API key sudah tersedia.
  void _pastikanApiKeyTersedia() {
    if (_apiKey.trim().isEmpty) {
      throw const ApiException(
        'API key belum diatur. Jalankan aplikasi dengan '
        '--dart-define=SIPORA_API_KEY=API_KEY_KAMU.',
      );
    }
  }

  /// GET: mengambil seluruh data pengajuan.
  Future<List<Pengajuan>> ambilDaftarPengajuan() async {
    _pastikanApiKeyTersedia();

    try {
      final response = await http
          .get(_endpoint, headers: _headers)
          .timeout(_timeout);

      if (response.statusCode == 404) {
        return [];
      }

      if (response.statusCode != 200) {
        throw ApiException(
          _pesanKesalahanServer(response, tindakan: 'mengambil data'),
          statusCode: response.statusCode,
        );
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! List) {
        throw const FormatException(
          'Format daftar pengajuan dari server tidak sesuai.',
        );
      }

      final List<Pengajuan> daftar = [];

      for (final item in decoded) {
        if (item is! Map) {
          throw const FormatException(
            'Data pengajuan memiliki format yang tidak valid.',
          );
        }

        final pengajuan = Pengajuan.fromJson(Map<String, dynamic>.from(item));

        daftar.add(pengajuan);
      }

      // Data terbaru ditampilkan lebih dahulu.
      daftar.sort((a, b) {
        final tanggalA = a.dibuatPada;
        final tanggalB = b.dibuatPada;

        if (tanggalA == null && tanggalB == null) {
          return 0;
        }

        if (tanggalA == null) return 1;
        if (tanggalB == null) return -1;

        return tanggalB.compareTo(tanggalA);
      });

      return daftar;
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Koneksi terlalu lama. Periksa internet dan coba kembali.',
      );
    } on FormatException {
      throw const ApiException('Data dari server tidak dapat dibaca.');
    } on http.ClientException {
      throw const ApiException(
        'Tidak dapat terhubung ke server. Periksa koneksi internet.',
      );
    } catch (_) {
      throw const ApiException(
        'Terjadi kesalahan saat mengambil data pengajuan.',
      );
    }
  }

  /// POST: mengirim pengajuan baru.
  Future<Pengajuan> kirimPengajuan(Pengajuan pengajuan) async {
    _pastikanApiKeyTersedia();

    try {
      final String namaMahasiswa = pengajuan.anggota.isNotEmpty
          ? pengajuan.anggota.first.nama
          : 'Mahasiswa';

      // RESTful API Dev menerima format:
      // {
      //   "name": "...",
      //   "data": { ... }
      // }
      final Map<String, dynamic> body = {
        'name': 'Pengajuan ${pengajuan.jenisPengajuan} - $namaMahasiswa',
        'data': pengajuan.toJson(),
      };

      final response = await http
          .post(_endpoint, headers: _headers, body: jsonEncode(body))
          .timeout(_timeout);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
          _pesanKesalahanServer(response, tindakan: 'mengirim pengajuan'),
          statusCode: response.statusCode,
        );
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! Map) {
        throw const FormatException(
          'Respons server memiliki format yang tidak sesuai.',
        );
      }

      return Pengajuan.fromJson(Map<String, dynamic>.from(decoded));
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Pengiriman membutuhkan waktu terlalu lama. '
        'Silakan coba kembali.',
      );
    } on FormatException {
      throw const ApiException('Respons server tidak dapat dibaca.');
    } on http.ClientException {
      throw const ApiException(
        'Tidak dapat mengirim data ke server. '
        'Periksa koneksi internet.',
      );
    } catch (_) {
      throw const ApiException('Terjadi kesalahan saat mengirim pengajuan.');
    }
  }

  /// PUT: memperbarui seluruh informasi pengajuan berdasarkan ID.
  Future<void> perbaruiPengajuan(Pengajuan pengajuan) async {
    _pastikanApiKeyTersedia();

    if (pengajuan.id.trim().isEmpty) {
      throw const ApiException(
        'ID pengajuan tidak valid. Data tidak dapat diperbarui.',
      );
    }

    try {
      final String namaMahasiswa = pengajuan.anggota.isNotEmpty
          ? pengajuan.anggota.first.nama
          : 'Mahasiswa';

      final Map<String, dynamic> body = {
        'name': 'Pengajuan ${pengajuan.jenisPengajuan} - $namaMahasiswa',
        'data': pengajuan.toJson(),
      };

      final response = await http
          .put(
            _endpointById(pengajuan.id),
            headers: _headers,
            body: jsonEncode(body),
          )
          .timeout(_timeout);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
          _pesanKesalahanServer(response, tindakan: 'memperbarui pengajuan'),
          statusCode: response.statusCode,
        );
      }
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Pembaruan membutuhkan waktu terlalu lama. Silakan coba kembali.',
      );
    } on http.ClientException {
      throw const ApiException(
        'Tidak dapat memperbarui data. Periksa koneksi internet.',
      );
    } catch (_) {
      throw const ApiException('Terjadi kesalahan saat memperbarui pengajuan.');
    }
  }

  /// DELETE: menghapus pengajuan berdasarkan ID.
  Future<void> hapusPengajuan(String id) async {
    _pastikanApiKeyTersedia();

    if (id.trim().isEmpty) {
      throw const ApiException(
        'ID pengajuan tidak valid. Data tidak dapat dihapus.',
      );
    }

    try {
      final response = await http
          .delete(_endpointById(id), headers: _headers)
          .timeout(_timeout);

      if (response.statusCode != 200 &&
          response.statusCode != 202 &&
          response.statusCode != 204) {
        throw ApiException(
          _pesanKesalahanServer(response, tindakan: 'menghapus pengajuan'),
          statusCode: response.statusCode,
        );
      }
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Penghapusan membutuhkan waktu terlalu lama. Silakan coba kembali.',
      );
    } on http.ClientException {
      throw const ApiException(
        'Tidak dapat menghapus data. Periksa koneksi internet.',
      );
    } catch (_) {
      throw const ApiException('Terjadi kesalahan saat menghapus pengajuan.');
    }
  }

  /// Membaca pesan kesalahan dari server.
  String _pesanKesalahanServer(
    http.Response response, {
    required String tindakan,
  }) {
    String detail = '';

    try {
      final decoded = jsonDecode(response.body);

      if (decoded is Map) {
        detail =
            decoded['message']?.toString() ??
            decoded['error']?.toString() ??
            '';
      }
    } catch (_) {
      detail = '';
    }

    final pesanDasar = 'Gagal $tindakan. Kode server: ${response.statusCode}.';

    if (detail.trim().isEmpty) {
      return pesanDasar;
    }

    return '$pesanDasar $detail';
  }
}
