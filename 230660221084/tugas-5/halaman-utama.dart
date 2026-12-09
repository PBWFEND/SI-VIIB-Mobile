// Tugas 5 — Prototype UI/UX: Layar Utama (Pemrograman Aplikasi Bergerak)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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

  // Data statis katalog menu dimsum mentai (memenuhi kebutuhan F-01)
  static const List> daftarMenu = [
    {
      'nama': 'Dimsum Ayam Mentai Original (6 pcs)',
      'varian': 'Saus mentai creamy khas Kumo + taburan nori',
      'harga': 'Rp22.000',
      'stok': 14,
    },
    {
      'nama': 'Dimsum Udang Mentai Torch (6 pcs)',
      'varian': 'Isian udang utuh dengan panggang torch aromatik',
      'harga': 'Rp26.000',
      'stok': 8,
    },
    {
      'nama': 'Dimsum Kepiting Mentai Spicy (6 pcs)',
      'varian': 'Saus mentai pedas level 2 + bubuk cabai Jepang',
      'harga': 'Rp25.000',
      'stok': 5,
    },
    {
      'nama': 'Dimsum Mozzarella Mentai Melt (6 pcs)',
      'varian': 'Topping keju mozzarella lumer + saus mentai',
      'harga': 'Rp28.000',
      'stok': 0,
    },
    {
      'nama': 'Platter Party Dimsum Mentai (16 pcs)',
      'varian': 'Mix ayam, udang, kepiting + 2 saus mentai',
      'harga': 'Rp58.000',
      'stok': 4,
    },
    {
      'nama': 'Gyoza Ayam Mentai Panggang (5 pcs)',
      'varian': 'Gyoza pan-seared dengan siraman mentai gurih',
      'harga': 'Rp20.000',
      'stok': 11,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restaurant_menu, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area ringkasan atas sesuai wireframe
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Katalog Dimsum Mentai Hari Ini',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Dikukus hangat dan di-torch segar sesuai pesanan. Pilih menu untuk mengatur varian saus & level pedas.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Header daftar menu
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Daftar Menu (F-01)',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${daftarMenu.length} menu',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Daftar item dengan ListView.builder (Card + ListTile) atau keadaan kosong
            Expanded(
              child: daftarMenu.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.no_food_outlined,
                            size: 56,
                            color: colorScheme.outline,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada menu dimsum mentai hari ini.',
                            style: textTheme.titleSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Silakan cek kembali saat jadwal Open PO berikutnya.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.outline,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: daftarMenu.length,
                      itemBuilder: (context, index) {
                        final menu = daftarMenu[index];
                        final nama = menu['nama'] as String;
                        final varian = menu['varian'] as String;
                        final harga = menu['harga'] as String;
                        final stok = menu['stok'] as int;
                        final tersedia = stok > 0;

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            leading: CircleAvatar(
                              backgroundColor: tersedia
                                  ? colorScheme.primaryContainer
                                  : colorScheme.surfaceContainerHighest,
                              child: Icon(
                                Icons.ramen_dining,
                                color: tersedia
                                    ? colorScheme.primary
                                    : colorScheme.onSurfaceVariant,
                              ),
                            ),
                            title: Text(
                              nama,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                '$varian\n$harga',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            isThreeLine: true,
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: tersedia
                                    ? colorScheme.tertiaryContainer
                                    : colorScheme.errorContainer,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                tersedia ? 'Stok: $stok' : 'Habis',
                                style: textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: tersedia
                                      ? colorScheme.onTertiaryContainer
                                      : colorScheme.onErrorContainer,
                                ),
                              ),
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
        onPressed: () {
          // Navigasi ke halaman detail/keranjang diimplementasikan pada Pertemuan 6
        },
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('Mulai Pesan'),
      ),
    );
  }
}