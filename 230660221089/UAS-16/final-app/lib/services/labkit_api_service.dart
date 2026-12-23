import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../models/data_alat.dart';
import '../../../../models/data_pengajuan.dart';
import '../../../../models/data_pengguna.dart';
import '../../../../models/status_pengajuan.dart';

abstract class LabKitDataSource {
  Future<List<DataPengajuan>> ambilDaftarPengajuanTerintegrasi();
  Future<DataPengajuan> kirimPengajuanBaru(DataPengajuan pengajuan);
}

class LabKitApiService implements LabKitDataSource {
  LabKitApiService({http.Client? client}) : _client = client ?? http.Client();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration batasWaktu = Duration(seconds: 10);

  final http.Client _client;

  Future<List<DataPengguna>> _ambilPengguna() async {
    final response = await _client
        .get(Uri.parse('$baseUrl/users'))
        .timeout(batasWaktu);

    _validasiStatusHttp(response.statusCode, 'data pengguna');

    final decoded = jsonDecode(response.body);
    if (decoded is! List<dynamic>) {
      throw const FormatException('Struktur data pengguna tidak valid.');
    }

    return decoded
        .whereType>()
        .map(DataPengguna.fromJson)
        .toList();
  }

  Future<List>> _ambilPostPengajuan() async {
    final response = await _client
        .get(Uri.parse('$baseUrl/posts'))
        .timeout(batasWaktu);

    _validasiStatusHttp(response.statusCode, 'data pengajuan');

    final decoded = jsonDecode(response.body);
    if (decoded is! List<dynamic>) {
      throw const FormatException('Struktur data pengajuan tidak valid.');
    }

    return decoded.take(15).whereType>().toList();
  }

  @override
  Future<List<DataPengajuan>> ambilDaftarPengajuanTerintegrasi() async {
    try {
      final hasilParalel = await Future.wait([
        _ambilPengguna(),
        _ambilPostPengajuan(),
      ]);

      final daftarPengguna = hasilParalel[0] as List<DataPengguna>;
      final daftarPost = hasilParalel[1] as List>;

      final petaPengguna = {
        for (final pengguna in daftarPengguna) pengguna.id: pengguna,
      };
      const katalog = DataAlat.katalogBawaan;

      return daftarPost.map((json) {
        final rawId = json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '0') ?? 0;
        final userId = json['userId'] is int
            ? json['userId'] as int
            : int.tryParse(json['userId']?.toString() ?? '0') ?? 0;

        final pemohon = petaPengguna[userId];
        final alat = katalog[rawId % katalog.length];
        final statusAwal = _terapkanAturanStatusBisnis(
          rawId,
          StatusPengajuan.dariString(json['status']?.toString()),
        );
        final judulPost = json['title']?.toString().trim();
        final keperluan = (judulPost != null && judulPost.isNotEmpty)
            ? judulPost
            : 'Praktikum laboratorium komputer';

        final tanggalSimulasi = '${(rawId % 28) + 1} Desember 2026';

        return DataPengajuan(
          id: rawId.toString(),
          userId: userId,
          alatId: alat.id,
          namaAlat: alat.namaAlat,
          namaPemohon: pemohon?.nama ?? 'Mahasiswa #$userId',
          emailPemohon: pemohon?.email ?? '-',
          tanggalPinjam: tanggalSimulasi,
          durasiJam: (rawId % 3) + 2,
          keperluan: keperluan,
          status: statusAwal,
        );
      }).toList();
    } on TimeoutException {
      throw Exception(
        'Waktu koneksi habis. Periksa koneksi internet lalu coba lagi.',
      );
    } on FormatException {
      throw Exception('Format data dari server tidak sesuai.');
    } catch (e) {
      final pesan = e.toString().replaceFirst('Exception: ', '');
      if (pesan.startsWith('Endpoint ') ||
          pesan.startsWith('Server ') ||
          pesan.startsWith('Gagal ')) {
        throw Exception(pesan);
      }
      throw Exception(
        'Tidak dapat terhubung ke server. Periksa koneksi lalu coba lagi.',
      );
    }
  }

  @override
  Future<DataPengajuan> kirimPengajuanBaru(DataPengajuan pengajuan) async {
    try {
      final response = await _client
          .post(
            Uri.parse('$baseUrl/posts'),
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(pengajuan.toJson()),
          )
          .timeout(batasWaktu);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception(
          'Gagal mengirim pengajuan ke server (HTTP ${response.statusCode}).',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Respon server tidak valid.');
      }

      final serverId = decoded['id']?.toString() ?? 'baru';
      final uniqueId =
          'srv-$serverId-${DateTime.now().millisecondsSinceEpoch}';

      return pengajuan.copyWith(
        id: uniqueId,
        status: StatusPengajuan.menunggu,
      );
    } on TimeoutException {
      throw Exception(
        'Pengiriman melebihi batas waktu. Silakan periksa koneksi dan coba lagi.',
      );
    } on FormatException {
      throw Exception('Format balasan server tidak sesuai.');
    } catch (e) {
      final pesan = e.toString().replaceFirst('Exception: ', '');
      if (pesan.startsWith('Gagal ')) {
        throw Exception(pesan);
      }
      throw Exception('Pengajuan gagal dikirim. Periksa koneksi lalu coba lagi.');
    }
  }

  StatusPengajuan _terapkanAturanStatusBisnis(
    int rawId,
    StatusPengajuan statusServer,
  ) {
    if (statusServer != StatusPengajuan.menunggu) {
      return statusServer;
    }
    if (rawId % 3 == 0) {
      return StatusPengajuan.disetujui;
    }
    if (rawId % 5 == 0) {
      return StatusPengajuan.ditolak;
    }
    return StatusPengajuan.menunggu;
  }

  void _validasiStatusHttp(int statusCode, String namaSumber) {
    if (statusCode == 200) return;
    if (statusCode == 404) {
      throw Exception('Endpoint $namaSumber tidak ditemukan (HTTP 404).');
    }
    if (statusCode >= 500) {
      throw Exception(
        'Server sedang mengalami gangguan saat memuat $namaSumber.',
      );
    }
    throw Exception('Gagal memuat $namaSumber (HTTP $statusCode).');
  }
}