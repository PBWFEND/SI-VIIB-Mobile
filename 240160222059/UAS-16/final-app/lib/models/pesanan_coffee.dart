// Bantuan: Gemini — model domain final Generasi Coffee (v1.0.0)
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';

enum StatusPesananCoffee {
  menunggu('Menunggu', Icons.schedule_rounded),
  diracik('Sedang Diracik', Icons.coffee_maker_rounded),
  selesai('Siap Diambil', Icons.check_circle_rounded);

  const StatusPesananCoffee(this.label, this.ikon);

  final String label;
  final IconData ikon;
}

class PesananCoffee {
  const PesananCoffee({
    required this.id,
    required this.namaPelanggan,
    required this.nomorMeja,
    required this.menuKopi,
    required this.jumlahCup,
    required this.catatanBarista,
    required this.status,
    required this.buktiBayarTerlampir,
  });

  final String id;
  final String namaPelanggan;
  final String nomorMeja;
  final String menuKopi;
  final int jumlahCup;
  final String catatanBarista;
  final StatusPesananCoffee status;
  final bool buktiBayarTerlampir;

  PesananCoffee copyWith({
    String? id,
    String? namaPelanggan,
    String? nomorMeja,
    String? menuKopi,
    int? jumlahCup,
    String? catatanBarista,
    StatusPesananCoffee? status,
    bool? buktiBayarTerlampir,
  }) {
    return PesananCoffee(
      id: id ?? this.id,
      namaPelanggan: namaPelanggan ?? this.namaPelanggan,
      nomorMeja: nomorMeja ?? this.nomorMeja,
      menuKopi: menuKopi ?? this.menuKopi,
      jumlahCup: jumlahCup ?? this.jumlahCup,
      catatanBarista: catatanBarista ?? this.catatanBarista,
      status: status ?? this.status,
      buktiBayarTerlampir: buktiBayarTerlampir ?? this.buktiBayarTerlampir,
    );
  }
}