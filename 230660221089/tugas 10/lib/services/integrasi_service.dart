import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/data_alat.dart';
import '../models/data_pengajuan.dart';
import '../models/data_pengguna.dart';

class IntegrasiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _batasWaktu = Duration(seconds: 10);

  /// Request 1: Mengambil daftar pemohon dari endpoint /users
  static Future<List<DataPengguna>> ambilPengguna() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/users'))
        .timeout(_batasWaktu);

    _validasiStatusHttp(response.statusCode, 'data pengguna');

    final List<dynamic> dataJson = jsonDecode(response.body) as List<dynamic>;
    return dataJson
        .map((item) => DataPengguna.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Request 2: Mengambil daftar alat laboratorium dari endpoint /comments
  static Future<List<DataAlat>> ambilAlat() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/comments'))
        .timeout(_batasWaktu);

    _validasiStatusHttp(response.statusCode, 'data alat laboratorium');

    final List<dynamic> dataJson = jsonDecode(response.body) as List<dynamic>;
    return dataJson
        .take(30)
        .map((item) => DataAlat.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Request 3: Mengambil daftar transaksi pengajuan dari endpoint /posts
  static Future<List<DataPengajuan>> ambilPengajuan() async {
    final response = await http
        .get(Uri.parse('$_baseUrl/posts'))
        .timeout(_batasWaktu);

    _validasiStatusHttp(response.statusCode, 'data pengajuan');

    final List<dynamic> dataJson = jsonDecode(response.body) as List<dynamic>;
    return dataJson
        .take(20)
        .map((item) => DataPengajuan.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Menggabungkan data dari beberapa endpoint secara paralel dengan Future.wait
  static Future<List<DataPengajuanRingkas>>
  ambilDataPengajuanTerintegrasi() async {
    try {
      final hasilParalel = await Future.wait([
        ambilPengguna(),
        ambilAlat(),
        ambilPengajuan(),
      ]);

      final daftarPengguna = hasilParalel[0] as List<DataPengguna>;
      final daftarAlat = hasilParalel[1] as List<DataAlat>;
      final daftarPengajuan = hasilParalel[2] as List<DataPengajuan>;

      // Indeks lookup berdasarkan identifier unik (userId dan alatId)
      final petaPengguna = {
        for (final pengguna in daftarPengguna) pengguna.id: pengguna,
      };
      final petaAlat = {for (final alat in daftarAlat) alat.id: alat};

      return daftarPengajuan.map((pengajuan) {
        final pemohon = petaPengguna[pengajuan.userId];
        final alat = petaAlat[pengajuan.alatId];
        final statusProses = _terapkanAturanStatusBisnis(pengajuan);

        return DataPengajuanRingkas(
          id: pengajuan.id,
          namaPemohon: pemohon?.nama ?? 'Mahasiswa #${pengajuan.userId}',
          emailPemohon: pemohon?.email ?? '-',
          namaAlat: alat?.namaAlat ?? 'Alat Lab #${pengajuan.alatId}',
          keperluan: pengajuan.keperluan,
          status: statusProses,
        );
      }).toList();
    } on TimeoutException {
      throw Exception(
        'Waktu koneksi habis (timeout). Periksa koneksi internet Anda.',
      );
    } on FormatException {
      throw Exception('Format response JSON dari server tidak sesuai.');
    } catch (e) {
      final pesan = e.toString().replaceFirst('Exception: ', '');
      throw Exception(pesan);
    }
  }

  /// Aturan proses bisnis: menentukan status awal pemrosesan pengajuan
  static StatusPengajuan _terapkanAturanStatusBisnis(DataPengajuan pengajuan) {
    if (pengajuan.status != StatusPengajuan.menunggu) {
      return pengajuan.status;
    }
    if (pengajuan.id % 3 == 0) {
      return StatusPengajuan.disetujui;
    }
    if (pengajuan.id % 5 == 0) {
      return StatusPengajuan.ditolak;
    }
    return StatusPengajuan.menunggu;
  }

  static void _validasiStatusHttp(int statusCode, String namaSumber) {
    if (statusCode == 200) return;
    if (statusCode == 404) {
      throw Exception('Endpoint $namaSumber tidak ditemukan (HTTP 404).');
    }
    if (statusCode >= 500) {
      throw Exception(
        'Server sedang mengalami gangguan saat memuat $namaSumber (HTTP $statusCode).',
      );
    }
    throw Exception('Gagal memuat $namaSumber (HTTP $statusCode).');
  }
}
