// Tugas 10 — Service Layer Integrasi Multi-Endpoint & Proses Bisnis (Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/model_integrasi.dart';

/// Service layer yang mengisolasi pengambilan data dari 3 endpoint REST API,
/// menggabungkannya dengan Future.wait, dan menerapkan aturan proses bisnis.
class IntegrasiKumoMentaiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _batasWaktu = Duration(seconds: 10);

  /// Endpoint 1: Mengambil daftar data pelanggan (GET /users).
  static Future<List<DataPelanggan>> ambilDaftarPelanggan() async {
    final url = Uri.parse('$_baseUrl/users');
    final response = await http.get(url).timeout(_batasWaktu);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => DataPelanggan.fromJson(item as Map<String, dynamic>))
          .toList();
    } else if (response.statusCode == 404) {
      throw Exception('Endpoint data pelanggan tidak ditemukan (HTTP 404).');
    } else {
      throw Exception(
        'Server gagal memuat data pelanggan (HTTP ${response.statusCode}).',
      );
    }
  }

  /// Endpoint 2: Mengambil daftar katalog menu mentai (GET /albums?_limit=5).
  static Future<List<DataMenuMentai>> ambilDaftarMenu() async {
    final url = Uri.parse('$_baseUrl/albums?_limit=5');
    final response = await http.get(url).timeout(_batasWaktu);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => DataMenuMentai.fromJson(item as Map<String, dynamic>))
          .toList();
    } else if (response.statusCode == 404) {
      throw Exception('Endpoint katalog menu tidak ditemukan (HTTP 404).');
    } else {
      throw Exception(
        'Server gagal memuat katalog menu (HTTP ${response.statusCode}).',
      );
    }
  }

  /// Endpoint 3: Mengambil daftar transaksi pesanan (GET /posts?_limit=10).
  static Future<List<DataPesananMentai>> ambilDaftarPesananMentah() async {
    final url = Uri.parse('$_baseUrl/posts?_limit=10');
    final response = await http.get(url).timeout(_batasWaktu);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map(
            (item) => DataPesananMentai.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } else if (response.statusCode == 404) {
      throw Exception('Endpoint transaksi pesanan tidak ditemukan (HTTP 404).');
    } else {
      throw Exception(
        'Server gagal memuat daftar pesanan (HTTP ${response.statusCode}).',
      );
    }
  }

  /// Mengambil 3 endpoint independen secara bersamaan dengan Future.wait,
  /// lalu menggabungkan data berdasarkan identifier userId dan menuId.
  static Future<List<PesananTerintegrasi>> ambilPesananTerintegrasi() async {
    try {
      final hasil = await Future.wait([
        ambilDaftarPelanggan(),
        ambilDaftarMenu(),
        ambilDaftarPesananMentah(),
      ]);

      final daftarPelanggan = hasil[0] as List<DataPelanggan>;
      final daftarMenu = hasil[1] as List<DataMenuMentai>;
      final daftarPesanan = hasil[2] as List<DataPesananMentai>;

      // Pemetaan lookup Map berdasarkan identifier unik (id) agar pencarian O(1)
      final Map<int, DataPelanggan> petaPelanggan = {
        for (final pelanggan in daftarPelanggan) pelanggan.id: pelanggan,
      };
      final Map<int, DataMenuMentai> petaMenu = {
        for (final menu in daftarMenu) menu.id: menu,
      };

      // Penggabungan data relasional + penerapan aturan perhitungan harga
      return daftarPesanan.map((pesanan) {
        final pelanggan = petaPelanggan[pesanan.userId];
        final menu = petaMenu[pesanan.menuId];

        final hargaSatuan = menu?.hargaSatuan ?? 25000;
        final totalHarga = AturanProsesPesanan.hitungTotalHarga(
          jumlahPorsi: pesanan.jumlahPorsi,
          hargaSatuan: hargaSatuan,
        );

        return PesananTerintegrasi(
          idPesanan: pesanan.id,
          userId: pesanan.userId,
          namaPelanggan:
              pelanggan?.nama ?? 'Pelanggan #${pesanan.userId}',
          alamatPelanggan:
              pelanggan?.alamat ?? 'Ambil di tempat',
          menuId: pesanan.menuId,
          namaMenu: menu?.namaMenu ?? 'Dimsum Mentai Reguler (6 pcs)',
          jumlahPorsi: pesanan.jumlahPorsi,
          hargaSatuan: hargaSatuan,
          totalHarga: totalHarga,
          catatanPedas: pesanan.catatanPedas,
          status: pesanan.status,
        );
      }).toList();
    } on TimeoutException {
      throw Exception(
        'Waktu tunggu integrasi server habis (timeout 10 detik). Periksa koneksi internet Anda.',
      );
    } on http.ClientException catch (e) {
      throw Exception(
        'Gagal terhubung ke layanan REST API: ${e.message}',
      );
    } on FormatException {
      throw Exception(
        'Format data JSON dari server tidak sesuai dengan struktur model.',
      );
    } catch (e) {
      throw Exception(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  /// Menerapkan transisi status proses bisnis pada item pesanan.
  static PesananTerintegrasi prosesTahapPesanan(
    PesananTerintegrasi pesanan,
  ) {
    final statusBerikutnya =
        AturanProsesPesanan.tahapBerikutnya(pesanan.status);
    return pesanan.salinDenganStatus(statusBerikutnya);
  }
}