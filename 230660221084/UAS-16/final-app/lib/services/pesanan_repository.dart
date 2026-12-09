// UAS Pertemuan 16 — Single Source of Truth Repository (Kumo Mentai v1.0.0)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/foundation.dart';
import '../models/pesanan_kumo.dart';

class PesananRepository extends ChangeNotifier {
  static const Map<String, int> katalogMenu = {
    'Dimsum Ayam Mentai (Isi 6)': 25000,
    'Dimsum Udang Keju Mentai (Isi 6)': 28000,
    'Dimsum Salmon Mentai (Isi 6)': 32000,
    'Platter Party Mentai (Isi 16)': 65000,
  };

  final List<PesananKumo> _daftarPesanan = [
    const PesananKumo(
      id: 'KM-101',
      namaPemesan: 'Nabila Putri',
      nomorWhatsApp: '081234567890',
      varianMenu: 'Dimsum Ayam Mentai (Isi 6)',
      jumlahPorsi: 2,
      hargaSatuan: 25000,
      alamatAntar: 'Jl. Anggrek No. 14, Sumedang Utara',
      lampiranBuktiBayar: 'Galeri: qris_nabila_km101.jpg (410 KB)',
      catatan: 'Extra saus mentai pedas dan taburan nori.',
      status: StatusPesanan.menunggu,
      waktuPesan: '10:15 WIB',
    ),
    const PesananKumo(
      id: 'KM-102',
      namaPemesan: 'Rizky Pratama',
      nomorWhatsApp: '085712349876',
      varianMenu: 'Platter Party Mentai (Isi 16)',
      jumlahPorsi: 1,
      hargaSatuan: 65000,
      alamatAntar: 'Perum Griya Asri Blok B-4, Sumedang',
      lampiranBuktiBayar: 'Kamera: struk_transfer_rizky.png (620 KB)',
      catatan: 'Antar sebelum pukul 12.00 WIB.',
      status: StatusPesanan.diproses,
      waktuPesan: '10:30 WIB',
    ),
    const PesananKumo(
      id: 'KM-103',
      namaPemesan: 'Salsa Maharani',
      nomorWhatsApp: '082198765432',
      varianMenu: 'Dimsum Udang Keju Mentai (Isi 6)',
      jumlahPorsi: 3,
      hargaSatuan: 28000,
      alamatAntar: 'Jl. Tampomas No. 22, Sumedang Kota',
      lampiranBuktiBayar: 'Galeri: bukti_qris_salsa.webp (380 KB)',
      catatan: 'Satu porsi dipisah tanpa cabai bubuk.',
      status: StatusPesanan.selesai,
      waktuPesan: '09:40 WIB',
    ),
  ];

  bool _sedangMemuat = false;
  String? _pesanError;
  StatusPesanan? _filterStatus;
  String _kataKunciCari = '';
  int _nomorUrutBerikutnya = 104;

  bool get sedangMemuat => _sedangMemuat;
  String? get pesanError => _pesanError;
  StatusPesanan? get filterStatus => _filterStatus;
  String get kataKunciCari => _kataKunciCari;

  List<PesananKumo> get semuaPesanan => List.unmodifiable(_daftarPesanan);

  /// Mengembalikan daftar pesanan berdasarkan kombinasi filter status dan kata kunci pencarian.
  List<PesananKumo> get daftarTersaring {
    final query = _kataKunciCari.trim().toLowerCase();
    return List.unmodifiable(
      _daftarPesanan.where((item) {
        final cocokStatus =
            _filterStatus == null || item.status == _filterStatus;
        final cocokPencarian = query.isEmpty ||
            item.namaPemesan.toLowerCase().contains(query) ||
            item.id.toLowerCase().contains(query) ||
            item.varianMenu.toLowerCase().contains(query);
        return cocokStatus && cocokPencarian;
      }),
    );
  }

  int hitungJumlahStatus(StatusPesanan status) {
    return _daftarPesanan.where((item) => item.status == status).length;
  }

  PesananKumo? cariById(String id) {
    for (final item in _daftarPesanan) {
      if (item.id == id) return item;
    }
    return null;
  }

  void aturFilterStatus(StatusPesanan? status) {
    _filterStatus = status;
    notifyListeners();
  }

  void aturKataKunciCari(String kataKunci) {
    _kataKunciCari = kataKunci;
    notifyListeners();
  }

  void resetFilterDanPencarian() {
    _filterStatus = null;
    _kataKunciCari = '';
    notifyListeners();
  }

  Future<PesananKumo> tambahPesanan({
    required String namaPemesan,
    required String nomorWhatsApp,
    required String varianMenu,
    required int jumlahPorsi,
    required String alamatAntar,
    required String lampiranBuktiBayar,
    required String catatan,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final harga = katalogMenu[varianMenu] ?? 25000;
    final pesananBaru = PesananKumo(
      id: 'KM-${_nomorUrutBerikutnya++}',
      namaPemesan: namaPemesan.trim(),
      nomorWhatsApp: nomorWhatsApp.trim(),
      varianMenu: varianMenu,
      jumlahPorsi: jumlahPorsi,
      hargaSatuan: harga,
      alamatAntar: alamatAntar.trim(),
      lampiranBuktiBayar: lampiranBuktiBayar,
      catatan: catatan.trim().isEmpty
          ? 'Tidak ada catatan tambahan'
          : catatan.trim(),
      status: StatusPesanan.menunggu,
      waktuPesan: 'Baru saja',
    );

    _daftarPesanan.insert(0, pesananBaru);
    if (_filterStatus != null && _filterStatus != StatusPesanan.menunggu) {
      _filterStatus = null;
    }
    _kataKunciCari = '';
    notifyListeners();
    return pesananBaru;
  }

  void ubahStatusPesanan(String id, StatusPesanan statusBaru) {
    final indeks = _daftarPesanan.indexWhere((item) => item.id == id);
    if (indeks == -1) return;

    _daftarPesanan[indeks] = _daftarPesanan[indeks].copyWith(
      status: statusBaru,
    );
    notifyListeners();
  }

  Future<void> muatUlangData() async {
    _sedangMemuat = true;
    _pesanError = null;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 250));

    _sedangMemuat = false;
    notifyListeners();
  }

  void simulasikanGangguanKoneksi() {
    _sedangMemuat = false;
    _pesanError =
        'Gagal terhubung ke layanan dapur Kumo Mentai. Periksa koneksi Anda lalu tekan Coba Lagi.';
    notifyListeners();
  }
}