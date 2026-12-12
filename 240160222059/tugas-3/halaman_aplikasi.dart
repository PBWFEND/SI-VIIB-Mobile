// Bantuan: Gemini — penyusunan struktur layout Column, Row, Stack, Padding, dan ListView.builder bebas RenderFlex overflow
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';

void main() {
  runApp(const GenerasiCoffeeApp());
}

class GenerasiCoffeeApp extends StatelessWidget {
  const GenerasiCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Generasi Coffee — Katalog Menu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const KatalogMenuHalaman(),
    );
  }
}

class KatalogMenuHalaman extends StatelessWidget {
  const KatalogMenuHalaman({super.key});

  // Data statis katalog menu Generasi Coffee (6 entri, memenuhi syarat minimal 4 entri)
  static const List> daftarMenu = [
    {
      'nama': 'Kopi Susu Gula Aren Generasi',
      'kategori': 'Signature Coffee',
      'harga': 'Rp 18.000',
      'tersedia': true,
    },
    {
      'nama': 'Americano Arabica Gayo',
      'kategori': 'Espresso Based',
      'harga': 'Rp 15.000',
      'tersedia': true,
    },
    {
      'nama': 'Caramel Macchiato Ice',
      'kategori': 'Espresso Based',
      'harga': 'Rp 22.000',
      'tersedia': true,
    },
    {
      'nama': 'Matcha Latte Uji Premium',
      'kategori': 'Non-Coffee',
      'harga': 'Rp 20.000',
      'tersedia': false,
    },
    {
      'nama': 'V60 Manual Brew Toraja',
      'kategori': 'Manual Brew',
      'harga': 'Rp 23.000',
      'tersedia': true,
    },
    {
      'nama': 'Croissant Butter Almond',
      'kategori': 'Pastry & Snack',
      'harga': 'Rp 17.000',
      'tersedia': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown.shade700,
        foregroundColor: Colors.white,
        title: const Text('Generasi Coffee — Menu'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Layout 1: Stack untuk banner sapaan & promo harian
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.brown.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selamat Datang di Generasi Coffee',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Pilih menu favoritmu untuk pemesanan cepat tanpa antre.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.brown.shade700,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'BUKA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Daftar Katalog Menu Hari Ini',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Layout 2: Expanded + ListView.builder untuk mencegah RenderFlex overflow
            Expanded(
              child: ListView.builder(
                itemCount: daftarMenu.length,
                itemBuilder: (context, index) {
                  final menu = daftarMenu[index];
                  final nama = menu['nama'] as String;
                  final kategori = menu['kategori'] as String;
                  final harga = menu['harga'] as String;
                  final tersedia = menu['tersedia'] as bool;

                  return MenuItemCard(
                    nama: nama,
                    kategori: kategori,
                    harga: harga,
                    tersedia: tersedia,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.brown.shade700,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('Pesanan'),
      ),
    );
  }
}

class MenuItemCard extends StatelessWidget {
  final String nama;
  final String kategori;
  final String harga;
  final bool tersedia;

  const MenuItemCard({
    super.key,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.tersedia,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        // Layout 3: Row untuk menyusun ikon, detail menu, dan harga/status secara horizontal
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: tersedia
                  ? Colors.brown.shade100
                  : Colors.grey.shade200,
              child: Icon(
                Icons.local_cafe,
                color: tersedia ? Colors.brown.shade800 : Colors.grey,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    kategori,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  harga,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tersedia ? 'Tersedia' : 'Habis',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: tersedia ? Colors.green.shade700 : Colors.red.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}