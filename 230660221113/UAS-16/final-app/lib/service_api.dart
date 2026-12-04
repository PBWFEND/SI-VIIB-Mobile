
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'data_pengajuan.dart';

class PengajuanService {
  PengajuanService({http.Client? client})
      : _client = client ?? http.Client();

  final http.Client _client;

  // Konfigurasi REST API
  static const String baseUrl = 'https://api.restful-api.dev';
  static const String namaKoleksi = 'faskampus';
  static const String awalanNama = 'FasKampus - ';

  // API Key diambil dari --dart-define saat menjalankan aplikasi.
  static const String apiKey = String.fromEnvironment(
    'RESTFUL_API_KEY',
  );

  static const Duration batasWaktu = Duration(seconds: 10);

  // Endpoint koleksi khusus FasKampus.
  static String get collectionUrl =>
      '$baseUrl/collections/$namaKoleksi/objects';

  // Header untuk setiap request.
  Map<String, String> get headers => {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
        'x-api-key': apiKey,
      };

  // Memastikan API Key sudah dimasukkan.
  void _periksaApiKey() {
    if (apiKey.trim().isEmpty) {
      throw Exception(
        'API Key belum dimasukkan. Jalankan aplikasi dengan '
        '--dart-define=RESTFUL_API_KEY=API_KEY_KAMU.',
      );
    }
  }

  // Menjalankan request dengan batas waktu.
  Future<http.Response> _request(
    Future<http.Response> Function() aksi,
  ) async {
    _periksaApiKey();

    try {
      return await aksi().timeout(batasWaktu);
    } on TimeoutException {
      throw Exception(
        'Permintaan melewati batas waktu 10 detik. '
        'Periksa koneksi internet.',
      );
    } on http.ClientException {
      throw Exception(
        'Tidak dapat terhubung ke server. '
        'Periksa koneksi internet.',
      );
    }
  }

  // Membaca pesan error dari server.
  String _pesanError(http.Response response) {
    try {
      final hasil = jsonDecode(response.body);

      if (hasil is Map && hasil['message'] != null) {
        return hasil['message'].toString();
      }

      if (hasil is Map && hasil['error'] != null) {
        return hasil['error'].toString();
      }
    } catch (_) {
      // Gunakan pesan default jika respons bukan JSON.
    }

    return response.body.isNotEmpty
        ? response.body
        : 'Tidak ada keterangan dari server.';
  }

  // Memeriksa status HTTP.
  void _periksaStatus(
    http.Response response,
    List<int> statusYangDiterima,
  ) {
    if (!statusYangDiterima.contains(response.statusCode)) {
      throw Exception(
        'Request gagal (${response.statusCode}): '
        '${_pesanError(response)}',
      );
    }
  }

  // Mengubah JSON dari server menjadi model DataPengajuan.
  DataPengajuan _ubahKePengajuan(Map<String, dynamic> json) {
    final data = json['data'];

    if (data is! Map) {
      throw const FormatException(
        'Data pengajuan dari server tidak sesuai.',
      );
    }

    final dataPengajuan = Map<String, dynamic>.from(data);

    dataPengajuan['id'] = json['id']?.toString() ?? '';

    return DataPengajuan.fromJson(dataPengajuan);
  }

  // GET: Mengambil seluruh pengajuan FasKampus.
  Future<List<DataPengajuan>> ambilDaftarPengajuan() async {
    final response = await _request(
      () => _client.get(
        Uri.parse(collectionUrl),
        headers: headers,
      ),
    );

    _periksaStatus(response, [200]);

    final hasil = jsonDecode(response.body);

    if (hasil is! List) {
      throw const FormatException(
        'Format daftar pengajuan dari server tidak sesuai.',
      );
    }

    final List<DataPengajuan> daftarPengajuan = [];

    for (final item in hasil) {
      if (item is! Map) continue;

      final json = Map<String, dynamic>.from(item);
      final nama = json['name']?.toString() ?? '';

      // Hanya mengambil data milik aplikasi FasKampus.
      if (!nama.startsWith(awalanNama)) continue;

      daftarPengajuan.add(_ubahKePengajuan(json));
    }

    return daftarPengajuan;
  }

  // POST: Menyimpan pengajuan baru.
  Future<DataPengajuan> kirimPengajuan(
    DataPengajuan pengajuan,
  ) async {
    final response = await _request(
      () => _client.post(
        Uri.parse(collectionUrl),
        headers: headers,
        body: jsonEncode({
          'name': '$awalanNama${pengajuan.namaFasilitas}',
          'data': {
            'namaFasilitas': pengajuan.namaFasilitas,
            'tanggal': pengajuan.tanggal,
            'jamMulai': pengajuan.jamMulai,
            'jamSelesai': pengajuan.jamSelesai,
            'tujuan': pengajuan.tujuan,
            'status': pengajuan.status,
          },
        }),
      ),
    );

    _periksaStatus(response, [200, 201]);

    final hasil = jsonDecode(response.body);

    if (hasil is! Map) {
      throw const FormatException(
        'Respons penyimpanan dari server tidak sesuai.',
      );
    }

    return _ubahKePengajuan(
      Map<String, dynamic>.from(hasil),
    );
  }

  // PATCH: Mengubah status pengajuan.
  Future<DataPengajuan> ubahStatusPengajuan(
    String id,
    String status,
  ) async {
    final url = '$collectionUrl/${Uri.encodeComponent(id)}';

    final response = await _request(
      () => _client.patch(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode({
          'data': {
            'status': status,
          },
        }),
      ),
    );

    _periksaStatus(response, [200]);

    final hasil = jsonDecode(response.body);

    if (hasil is! Map) {
      throw const FormatException(
        'Respons perubahan status dari server tidak sesuai.',
      );
    }

    return _ubahKePengajuan(
      Map<String, dynamic>.from(hasil),
    );
  }

  // DELETE: Menghapus pengajuan.
  Future<void> hapusPengajuan(String id) async {
    final url = '$collectionUrl/${Uri.encodeComponent(id)}';

    final response = await _request(
      () => _client.delete(
        Uri.parse(url),
        headers: headers,
      ),
    );

    _periksaStatus(response, [200, 204]);
  }

  // Menutup HTTP Client.
  void dispose() {
    _client.close();
  }
}