import 'package:flutter/material.dart';

enum StatusBarang {
  belumDibeli('Belum Dibeli'),
  sudahDibeli('Sudah Dibeli'),
  diserahkan('Diserahkan');

  const StatusBarang(this.label);

  final String label;

  IconData get ikon {
    switch (this) {
      case StatusBarang.belumDibeli:
        return Icons.shopping_bag_outlined;
      case StatusBarang.sudahDibeli:
        return Icons.inventory_2_outlined;
      case StatusBarang.diserahkan:
        return Icons.check_circle_outline;
    }
  }

  Color warnaLatar(ColorScheme scheme) {
    switch (this) {
      case StatusBarang.belumDibeli:
        return scheme.tertiaryContainer;
      case StatusBarang.sudahDibeli:
        return scheme.secondaryContainer;
      case StatusBarang.diserahkan:
        return scheme.primaryContainer;
    }
  }

  Color warnaTeks(ColorScheme scheme) {
    switch (this) {
      case StatusBarang.belumDibeli:
        return scheme.onTertiaryContainer;
      case StatusBarang.sudahDibeli:
        return scheme.onSecondaryContainer;
      case StatusBarang.diserahkan:
        return scheme.onPrimaryContainer;
    }
  }
}

enum StatusBayar {
  belumBayar('Belum Bayar'),
  dp('DP 50%'),
  lunas('Lunas');

  const StatusBayar(this.label);

  final String label;
}

class PesananJastip {
  const PesananJastip({
    required this.id,
    required this.namaPemesan,
    required this.kontakPemesan,
    required this.namaBarang,
    required this.kategori,
    required this.jumlah,
    required this.hargaModalSatuan,
    required this.hargaJualSatuan,
    required this.statusBayar,
    required this.statusBarang,
    this.catatan,
  });

  final String id;
  final String namaPemesan;
  final String kontakPemesan;
  final String namaBarang;
  final String kategori;
  final int jumlah;
  final int hargaModalSatuan;
  final int hargaJualSatuan;
  final StatusBayar statusBayar;
  final StatusBarang statusBarang;
  final String? catatan;

  int get totalModal => jumlah * hargaModalSatuan;

  int get totalJual => jumlah * hargaJualSatuan;

  int get estimasiLaba => totalJual - totalModal;

  PesananJastip copyWith({
    String? id,
    String? namaPemesan,
    String? kontakPemesan,
    String? namaBarang,
    String? kategori,
    int? jumlah,
    int? hargaModalSatuan,
    int? hargaJualSatuan,
    StatusBayar? statusBayar,
    StatusBarang? statusBarang,
    String? catatan,
  }) {
    return PesananJastip(
      id: id ?? this.id,
      namaPemesan: namaPemesan ?? this.namaPemesan,
      kontakPemesan: kontakPemesan ?? this.kontakPemesan,
      namaBarang: namaBarang ?? this.namaBarang,
      kategori: kategori ?? this.kategori,
      jumlah: jumlah ?? this.jumlah,
      hargaModalSatuan: hargaModalSatuan ?? this.hargaModalSatuan,
      hargaJualSatuan: hargaJualSatuan ?? this.hargaJualSatuan,
      statusBayar: statusBayar ?? this.statusBayar,
      statusBarang: statusBarang ?? this.statusBarang,
      catatan: catatan ?? this.catatan,
    );
  }
}
