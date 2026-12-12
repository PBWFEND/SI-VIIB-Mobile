// Bantuan: Gemini — implementasi halaman utama Generasi Coffee dengan tema terpusat, Chip status, dan empty state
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
      title: 'Generasi Coffee Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const HalamanUtamaKatalog(),
    );
  }
}

class HalamanUtamaKatalog extends StatelessWidget {
  const HalamanUtamaKatalog({super.key});

  // Data katalog menu sesuai pemetaan F-01 pada Tugas 4
  static const List daftarMenu = [
    {
      'nama': 'Kopi Susu Gula Aren Generasi',
      'kategori': 'Signature Coffee • Hot / Ice',
      'harga': 'Rp 18.000',
      'status': 'Tersedia',
    },
    {
      'nama': 'Americano Arabica Gayo',
      'kategori': 'Espresso Based • Hot / Ice',
      'harga': 'Rp 15.000',
      'status': 'Tersedia',
    },
    {
      'nama': 'Caramel Macchiato Ice',
      'kategori': 'Espresso Based • Ice',
      'harga': 'Rp 22.000',
      'status': 'Tersedia',
    },
    {
      'nama': 'Matcha Latte Uji Premium',
      'kategori': 'Non-Coffee • Hot / Ice',
      'harga': 'Rp 20.000',
      'status': 'Habis',
    },
    {
      'nama': 'V60 Manual Brew Toraja',
      'kategori': 'Manual Brew • Hot',
      'harga': 'Rp 23.000',
      'status': 'Tersedia',
    },
    {
      'nama': 'Croissant Butter Almond',
      'kategori': 'Pastry & Snack',
      'harga': 'Rp 17.000',
      'status': 'Tersedia',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee'),
        centerTitle: false,
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area 1 pada Wireframe: Ringkasan sambutan & jam operasional kedai
            Card(
              color: skemaWarna.secondaryContainer,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.storefront_rounded,
                      size: 36,
                      color: skemaWarna.onSecondaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Halo, Pelanggan Generasi Coffee!',
                            style: gayaTeks.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: skemaWarna.onSecondaryContainer,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Pesan kopi favoritmu dari meja atau dalam perjalanan tanpa antre di kasir.',
                            style: gayaTeks.bodySmall?.copyWith(
                              color: skemaWarna.onSecondaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Area 2 pada Wireframe: Judul bagian daftar katalog menu (F-01)
            Text(
              'Katalog Menu Hari Ini',
              style: gayaTeks.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: skemaWarna.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pilih menu yang tersedia untuk menyesuaikan varian suhu dan gula',
              style: gayaTeks.bodySmall?.copyWith(
                color: skemaWarna.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            // Area 3 pada Wireframe: Daftar menu dengan ListView.builder & keadaan kosong
            Expanded(
              child: daftarMenu.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.coffee_maker_outlined,
                            size: 64,
                            color: skemaWarna.outline,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada menu tersedia saat ini',
                            style: gayaTeks.titleSmall?.copyWith(
                              color: skemaWarna.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Silakan periksa kembali beberapa saat lagi.',
                            style: gayaTeks.bodySmall?.copyWith(
                              color: skemaWarna.outline,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: daftarMenu.length,
                      itemBuilder: (context, index) {
                        final Map item = daftarMenu[index] as Map;
                        final String nama = item['nama'] as String;
                        final String kategori = item['kategori'] as String;
                        final String harga = item['harga'] as String;
                        final String status = item['status'] as String;
                        final bool isTersedia = status == 'Tersedia';

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            leading: CircleAvatar(
                              backgroundColor: isTersedia
                                  ? skemaWarna.primaryContainer
                                  : skemaWarna.surfaceContainerHighest,
                              child: Icon(
                                Icons.local_cafe_rounded,
                                color: isTersedia
                                    ? skemaWarna.primary
                                    : skemaWarna.outline,
                              ),
                            ),
                            title: Text(
                              nama,
                              style: gayaTeks.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Text(
                                '$kategori\n$harga',
                                style: gayaTeks.bodySmall?.copyWith(
                                  color: skemaWarna.onSurfaceVariant,
                                ),
                              ),
                            ),
                            isThreeLine: true,
                            trailing: Chip(
                              label: Text(
                                status,
                                style: gayaTeks.labelSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: isTersedia
                                      ? skemaWarna.onPrimaryContainer
                                      : skemaWarna.onErrorContainer,
                                ),
                              ),
                              backgroundColor: isTersedia
                                  ? skemaWarna.primaryContainer
                                  : skemaWarna.errorContainer,
                              side: BorderSide.none,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      // Area 4 pada Wireframe: Satu aksi utama menuju Keranjang & Checkout (F-03)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Navigasi ke Keranjang & Checkout disiapkan pada Pertemuan 6.'),
            ),
          );
        },
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('Lihat Keranjang'),
      ),
    );
  }
}