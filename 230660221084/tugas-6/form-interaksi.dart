// Tugas 6 — Navigasi dan Interaksi (Pemrograman Aplikasi Bergerak)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB
// Domain : Usaha Mikro Dimsum Mentai (Kumo Mentai)

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Model data sederhana (read-only) untuk dikirim antarlayar melalui arguments.
class DataMenuMentai {
  final String nama;
  final String varian;
  final String harga;
  final int stok;

  const DataMenuMentai({
    required this.nama,
    required this.varian,
    required this.harga,
    required this.stok,
  });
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
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanUtamaKumoMentai(),
        '/detail-menu': (context) => const HalamanDetailMenu(),
        '/checkout': (context) => const HalamanCheckout(),
      },
    );
  }
}

/// Route '/' — Halaman Utama (Katalog Menu) memenuhi F-01.
class HalamanUtamaKumoMentai extends StatelessWidget {
  const HalamanUtamaKumoMentai({super.key});

  static const daftarMenu = <DataMenuMentai>[
    DataMenuMentai(
      nama: 'Dimsum Ayam Mentai Original (6 pcs)',
      varian: 'Saus mentai creamy khas Kumo + taburan nori',
      harga: 'Rp22.000',
      stok: 14,
    ),
    DataMenuMentai(
      nama: 'Dimsum Udang Mentai Torch (6 pcs)',
      varian: 'Isian udang utuh dengan panggang torch aromatik',
      harga: 'Rp26.000',
      stok: 8,
    ),
    DataMenuMentai(
      nama: 'Dimsum Kepiting Mentai Spicy (6 pcs)',
      varian: 'Saus mentai pedas level 2 + bubuk cabai Jepang',
      harga: 'Rp25.000',
      stok: 5,
    ),
    DataMenuMentai(
      nama: 'Dimsum Mozzarella Mentai Melt (6 pcs)',
      varian: 'Topping keju mozzarella lumer + saus mentai',
      harga: 'Rp28.000',
      stok: 0,
    ),
    DataMenuMentai(
      nama: 'Platter Party Dimsum Mentai (16 pcs)',
      varian: 'Mix ayam, udang, kepiting + 2 saus mentai',
      harga: 'Rp58.000',
      stok: 4,
    ),
    DataMenuMentai(
      nama: 'Gyoza Ayam Mentai Panggang (5 pcs)',
      varian: 'Gyoza pan-seared dengan siraman mentai gurih',
      harga: 'Rp20.000',
      stok: 11,
    ),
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
                    'Ketuk salah satu menu untuk melihat detail varian & stok, atau tekan Buat Pesanan.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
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
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: daftarMenu.length,
                      itemBuilder: (context, index) {
                        final menu = daftarMenu[index];
                        final tersedia = menu.stok > 0;

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/detail-menu',
                                arguments: menu,
                              );
                            },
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
                              menu.nama,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                '${menu.varian}\n${menu.harga}',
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
                                tersedia ? 'Stok: ${menu.stok}' : 'Habis',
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
          Navigator.pushNamed(context, '/checkout');
        },
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        icon: const Icon(Icons.shopping_bag_outlined),
        label: const Text('Buat Pesanan'),
      ),
    );
  }
}

/// Route '/detail-menu' — Halaman Detail Menu (read-only dari arguments) memenuhi F-02.
class HalamanDetailMenu extends StatelessWidget {
  const HalamanDetailMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Membaca arguments dengan pemeriksaan tipe eksplisit dan cabang null
    final args = ModalRoute.of(context)?.settings.arguments;
    final menu = args is DataMenuMentai ? args : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: const Text('Detail Menu'),
      ),
      body: menu == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 56,
                      color: colorScheme.outline,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Data menu tidak tersedia. Silakan pilih menu terlebih dahulu dari halaman katalog.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali ke Katalog'),
                    ),
                  ],
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: colorScheme.primaryContainer,
                                child: Icon(
                                  Icons.ramen_dining,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  menu.nama,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          Text(
                            'Deskripsi & Varian Saus',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(menu.varian, style: textTheme.bodyMedium),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Harga per Porsi',
                                    style: textTheme.labelMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    menu.harga,
                                    style: textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: menu.stok > 0
                                      ? colorScheme.tertiaryContainer
                                      : colorScheme.errorContainer,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  menu.stok > 0
                                      ? 'Tersedia (${menu.stok} porsi)'
                                      : 'Stok Habis',
                                  style: textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: menu.stok > 0
                                        ? colorScheme.onTertiaryContainer
                                        : colorScheme.onErrorContainer,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: menu.stok > 0
                        ? () {
                            Navigator.pushNamed(
                              context,
                              '/checkout',
                              arguments: menu,
                            );
                          }
                        : null,
                    icon: const Icon(Icons.shopping_cart_checkout),
                    label: Text(
                      menu.stok > 0
                          ? 'Pesan Menu Ini'
                          : 'Tidak Dapat Dipesan (Stok Habis)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali ke Katalog'),
                  ),
                ],
              ),
            ),
    );
  }
}

/// Route '/checkout' — Halaman Keranjang & Checkout (Form + Validasi) memenuhi F-02 & F-03.
class HalamanCheckout extends StatefulWidget {
  const HalamanCheckout({super.key});

  @override
  State<HalamanCheckout> createState() => _HalamanCheckoutState();
}

class _HalamanCheckoutState extends State<HalamanCheckout> {
  final _formKey = GlobalKey<FormState>();

  final _namaPemesanController = TextEditingController();
  final _menuPesananController = TextEditingController();
  final _jumlahPorsiController = TextEditingController(text: '1');
  final _catatanVarianController = TextEditingController();
  final _alamatController = TextEditingController();

  bool _sudahInisialisasi = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_sudahInisialisasi) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is DataMenuMentai) {
        _menuPesananController.text = args.nama;
      }
      _sudahInisialisasi = true;
    }
  }

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _menuPesananController.dispose();
    _jumlahPorsiController.dispose();
    _catatanVarianController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  void _kirimPesanan(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final nama = _namaPemesanController.text.trim();
    final menu = _menuPesananController.text.trim();
    final porsi = _jumlahPorsiController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan $porsi porsi "$menu" atas nama $nama berhasil dikirim (simulasi).',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: const Text('Keranjang & Checkout'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Lengkapi Data Pemesanan (F-03)',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pastikan seluruh kolom diisi dengan benar sebelum mengirim pesanan ke dapur Kumo Mentai.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaPemesanController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemesan',
                hintText: 'Contoh: Nabila Putri',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama pemesan wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _menuPesananController,
              decoration: const InputDecoration(
                labelText: 'Menu Dimsum Mentai',
                hintText: 'Contoh: Dimsum Ayam Mentai Original (6 pcs)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.ramen_dining_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama menu dimsum mentai wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _jumlahPorsiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Porsi',
                hintText: 'Minimal 1 porsi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.format_list_numbered),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Jumlah porsi wajib diisi.';
                }
                final angka = int.tryParse(value.trim());
                if (angka == null || angka <= 0) {
                  return 'Jumlah porsi harus berupa angka lebih dari 0.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _catatanVarianController,
              decoration: const InputDecoration(
                labelText: 'Varian Saus & Level Pedas (F-02)',
                hintText: 'Contoh: Mentai Original, Pedas Level 1',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.local_fire_department_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Varian saus dan level pedas wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _alamatController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Metode Pengambilan / Alamat Antar',
                hintText: 'Contoh: Ambil di tempat / Antar ke Kost Melati No. 12',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Metode pengambilan atau alamat antar wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => _kirimPesanan(context),
              icon: const Icon(Icons.send_outlined),
              label: const Text('Kirim Pesanan'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Batal dan Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}