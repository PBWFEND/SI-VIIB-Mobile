// Bantuan: Gemini — repository terpusat & serialisasi JSON lokal Generasi Coffee (v1.0.0)
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/pesanan_coffee.dart';

class PesananRepository extends ChangeNotifier {
  final List<PesananCoffee> _daftarPesanan = [
    const PesananCoffee(
      id: 'ORD-101',
      namaPelanggan: 'Raka Pratama',
      nomorMeja: 'Meja 02',
      menuKopi: 'Kopi Susu Gula Aren Generasi',
      jumlahCup: 2,
      catatanBarista: 'Less sugar, es batu normal',
      status: StatusPesananCoffee.menunggu,
      buktiBayarTerlampir: true,
    ),
    const PesananCoffee(
      id: 'ORD-102',
      namaPelanggan: 'Nadia Putri',
      nomorMeja: 'Meja 05',
      menuKopi: 'Americano Arabica Gayo',
      jumlahCup: 1,
      catatanBarista: 'Hot tanpa gula',
      status: StatusPesananCoffee.diracik,
      buktiBayarTerlampir: false,
    ),
  ];

  int _urutanId = 103;
  bool _sedangMemuat = false;
  String? _pesanGagal;

  bool get sedangMemuat => _sedangMemuat;
  String? get pesanGagal => _pesanGagal;

  List<PesananCoffee> get semuaPesanan => List.unmodifiable(_daftarPesanan);

  PesananCoffee? cariById(String id) {
    for (final PesananCoffee item in _daftarPesanan) {
      if (item.id == id) return item;
    }
    return null;
  }

  Future<void> muatUlangData({bool simulasikanGagal = false}) async {
    _sedangMemuat = true;
    _pesanGagal = null;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 200));

    if (simulasikanGagal) {
      _sedangMemuat = false;
      _pesanGagal =
          'Gagal terhubung ke layanan antrean kedai. Periksa koneksi lalu coba lagi.';
      notifyListeners();
      return;
    }

    _sedangMemuat = false;
    notifyListeners();
  }

  Future<PesananCoffee> tambahPesanan({
    required String namaPelanggan,
    required String nomorMeja,
    required String menuKopi,
    required int jumlahCup,
    required String catatanBarista,
    bool buktiBayarTerlampir = false,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));

    final PesananCoffee pesananBaru = PesananCoffee(
      id: 'ORD-${_urutanId++}',
      namaPelanggan: namaPelanggan.trim(),
      nomorMeja: nomorMeja.trim(),
      menuKopi: menuKopi,
      jumlahCup: jumlahCup,
      catatanBarista: catatanBarista.trim().isEmpty
          ? 'Standar racikan barista'
          : catatanBarista.trim(),
      status: StatusPesananCoffee.menunggu,
      buktiBayarTerlampir: buktiBayarTerlampir,
    );

    _daftarPesanan.insert(0, pesananBaru);
    _pesanGagal = null;
    notifyListeners();
    return pesananBaru;
  }

  void ubahStatusPesanan(String id, StatusPesananCoffee statusBaru) {
    final int indeks =
        _daftarPesanan.indexWhere((PesananCoffee item) => item.id == id);
    if (indeks == -1) return;

    _daftarPesanan[indeks] = _daftarPesanan[indeks].copyWith(status: statusBaru);
    notifyListeners();
  }

  void tandaiBuktiBayarTerlampir(String id) {
    final int indeks =
        _daftarPesanan.indexWhere((PesananCoffee item) => item.id == id);
    if (indeks == -1) return;

    _daftarPesanan[indeks] =
        _daftarPesanan[indeks].copyWith(buktiBayarTerlampir: true);
    notifyListeners();
  }

  void hapusPesanan(String id) {
    _daftarPesanan.removeWhere((PesananCoffee item) => item.id == id);
    notifyListeners();
  }

  /// Serialisasi cadangan data antrean ke JSON lokal
  String eksporJsonLokal() {
    final List> data = _daftarPesanan
        .map(
          (PesananCoffee e) => <String, dynamic>{
            'id': e.id,
            'namaPelanggan': e.namaPelanggan,
            'nomorMeja': e.nomorMeja,
            'menuKopi': e.menuKopi,
            'jumlahCup': e.jumlahCup,
            'catatanBarista': e.catatanBarista,
            'status': e.status.name,
            'buktiBayarTerlampir': e.buktiBayarTerlampir,
          },
        )
        .toList();
    return jsonEncode(data);
  }
}