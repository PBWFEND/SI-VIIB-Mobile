// Tugas 3 — Halaman Aplikasi Sederhana (Pemrograman Aplikasi Bergerak)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

import 'package:flutter/material.dart';

void main() {
  runApp(const KumoMentaiApp());
}

class KumoMentaiApp extends StatelessWidget {
  const KumoMentaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HalamanUtamaKumoMentai(),
    );
  }
}

class HalamanUtamaKumoMentai extends StatelessWidget {
  const HalamanUtamaKumoMentai({super.key});

  // Data statis katalog menu usaha mikro dimsum mentai (6 entri)
  static const List> daftarMenu = [
    {
      'nama': 'Dimsum Ayam Mentai Original (6 pcs)',
      'varian': 'Saus mentai creamy khas Kumo + taburan nori',
      'harga': 'Rp22.000',
      'kategori': 'Best Seller',
      'stok': 14,
    },
    {
      'nama': 'Dimsum Udang Mentai Torch (6 pcs)',
      'varian': 'Isian udang utuh dengan panggang torch aromatik',
      'harga': 'Rp26.000',
      'kategori': 'Favorit',
      'stok': 8,
    },
    {
      'nama': 'Dimsum Kepiting Mentai Spicy (6 pcs)',
      'varian': 'Saus mentai pedas level 2 + bubuk cabai Jepang',
      'harga': 'Rp25.000',
      'kategori': 'Pedas',
      'stok': 5,
    },
    {
      'nama': 'Dimsum Mozzarella Mentai Melt (6 pcs)',
      'varian': 'Topping keju mozzarella lumer + saus mentai',
      'harga': 'Rp28.000',
      'kategori': 'Spesial',
      'stok': 0,
    },
    {
      'nama': 'Platter Party Dimsum Mentai (16 pcs)',
      'varian': 'Mix ayam, udang, kepiting + 2 saus mentai',
      'harga': 'Rp58.000',
      'kategori': 'Paket Hemat',
      'stok': 4,
    },
    {
      'nama': 'Gyoza Ayam Mentai Panggang (5 pcs)',
      'varian': 'Gyoza pan-seared dengan siraman mentai gurih',
      'harga': 'Rp20.000',
      'kategori': 'Menu Baru',
      'stok': 11,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange.shade50,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restaurant_menu, color: Colors.deepOrange),
            SizedBox(width: 8),
            Text(
              'Kumo Mentai',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Layout 1: Stack + Positioned untuk banner informasi toko
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.deepOrange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: 76.0),
                        child: Text(
                          'Katalog Dimsum Mentai',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Dikukus hangat dan di-torch segar setiap hari sesuai pesanan.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Open PO',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Layout 2: Row untuk subjudul dan ringkasan jumlah menu
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Daftar Menu Hari Ini',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${daftarMenu.length} menu',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Layout 3: Expanded + ListView.builder untuk daftar katalog menu
            Expanded(
              child: ListView.builder(
                itemCount: daftarMenu.length,
                itemBuilder: (context, index) {
                  final menu = daftarMenu[index];
                  final nama = menu['nama'] as String;
                  final varian = menu['varian'] as String;
                  final harga = menu['harga'] as String;
                  final kategori = menu['kategori'] as String;
                  final stok = menu['stok'] as int;
                  final tersedia = stok > 0;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    elevation: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: tersedia
                                  ? Colors.deepOrange.shade50
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.ramen_dining,
                              color: tersedia ? Colors.deepOrange : Colors.grey,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  kategori.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepOrange.shade700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  nama,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  varian,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  harga,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: tersedia
                                  ? Colors.green.shade50
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              tersedia ? 'Stok: $stok' : 'Habis',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: tersedia
                                    ? Colors.green.shade800
                                    : Colors.grey.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('Pesan Sekarang'),
      ),
    );
  }
}