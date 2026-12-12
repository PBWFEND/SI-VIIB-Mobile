// Bantuan: Gemini — perbaikan interpolasi string ${jumlah}x bebas error untuk Pertemuan 6
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';

void main() {
  runApp(const GenerasiCoffeeNavApp());
}

// Alias agar test/widget_test.dart bawaan Flutter tidak ikut memunculkan error
class MyApp extends GenerasiCoffeeNavApp {
  const MyApp({super.key});
}

// Kelas data sederhana untuk dikirim antarlayar melalui arguments
class DataMenuKopi {
  final String nama;
  final String kategori;
  final String harga;
  final String deskripsi;
  final bool tersedia;

  const DataMenuKopi({
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
    required this.tersedia,
  });
}

class GenerasiCoffeeNavApp extends StatelessWidget {
  const GenerasiCoffeeNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — Navigasi & Interaksi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LayarKatalogUtama(),
        '/detail': (context) => const LayarDetailMenu(),
        '/form-pesan': (context) => const LayarFormPemesanan(),
      },
    );
  }
}

// ============================================================================
// LAYAR 1: Halaman Utama (Katalog Menu) — Route: '/' (F-01)
// ============================================================================
class LayarKatalogUtama extends StatelessWidget {
  const LayarKatalogUtama({super.key});

  static const List<DataMenuKopi> daftarMenu = [
    DataMenuKopi(
      nama: 'Kopi Susu Gula Aren Generasi',
      kategori: 'Signature Coffee • Hot / Ice',
      harga: 'Rp 18.000',
      deskripsi:
          'Perpaduan espresso house blend Arabica-Robusta dengan susu segar dan gula aren organik pilihan.',
      tersedia: true,
    ),
    DataMenuKopi(
      nama: 'Americano Arabica Gayo',
      kategori: 'Espresso Based • Hot / Ice',
      harga: 'Rp 15.000',
      deskripsi:
          'Ekstraksi single origin Arabica Gayo dengan karakter rasa bersih, fruity, dan tingkat keasaman seimbang.',
      tersedia: true,
    ),
    DataMenuKopi(
      nama: 'Caramel Macchiato Ice',
      kategori: 'Espresso Based • Ice',
      harga: 'Rp 22.000',
      deskripsi:
          'Susu dingin lembut berpadu sirup vanila, shot espresso, dan saus karamel di lapisan atas.',
      tersedia: true,
    ),
    DataMenuKopi(
      nama: 'Matcha Latte Uji Premium',
      kategori: 'Non-Coffee • Hot / Ice',
      harga: 'Rp 20.000',
      deskripsi:
          'Bubuk teh hijau Uji autentik yang dikocok lembut bersama susu segar tanpa pemanis berlebih.',
      tersedia: false,
    ),
    DataMenuKopi(
      nama: 'V60 Manual Brew Toraja',
      kategori: 'Manual Brew • Hot',
      harga: 'Rp 23.000',
      deskripsi:
          'Seduhan manual metode pour-over biji kopi Toraja Sapan dengan aroma rempah dan cokelat gelap.',
      tersedia: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: skemaWarna.secondaryContainer,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.local_cafe_rounded,
                      size: 32,
                      color: skemaWarna.onSecondaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Katalog Menu Generasi Coffee',
                            style: gayaTeks.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: skemaWarna.onSecondaryContainer,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Ketuk kartu menu untuk melihat detail atau tekan Pesan Sekarang.',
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
            const SizedBox(height: 14),
            Text(
              'Pilih Menu Minuman',
              style: gayaTeks.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: daftarMenu.length,
                itemBuilder: (context, index) {
                  final DataMenuKopi menu = daftarMenu[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: menu.tersedia
                            ? skemaWarna.primaryContainer
                            : skemaWarna.surfaceContainerHighest,
                        child: Icon(
                          Icons.coffee_rounded,
                          color: menu.tersedia
                              ? skemaWarna.primary
                              : skemaWarna.outline,
                        ),
                      ),
                      title: Text(
                        menu.nama,
                        style: gayaTeks.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text('${menu.kategori}\n${menu.harga}'),
                      isThreeLine: true,
                      trailing: Chip(
                        label: Text(
                          menu.tersedia ? 'Tersedia' : 'Habis',
                          style: gayaTeks.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: menu.tersedia
                                ? skemaWarna.onPrimaryContainer
                                : skemaWarna.onErrorContainer,
                          ),
                        ),
                        backgroundColor: menu.tersedia
                            ? skemaWarna.primaryContainer
                            : skemaWarna.errorContainer,
                        side: BorderSide.none,
                      ),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/detail',
                          arguments: menu,
                        );
                      },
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
          Navigator.pushNamed(context, '/form-pesan');
        },
        icon: const Icon(Icons.edit_note_rounded),
        label: const Text('Pesan Sekarang'),
      ),
    );
  }
}

// ============================================================================
// LAYAR 2: Detail Menu (Read-Only) — Route: '/detail' (F-01 & F-02)
// ============================================================================
class LayarDetailMenu extends StatelessWidget {
  const LayarDetailMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    final Object? args = ModalRoute.of(context)?.settings.arguments;
    final DataMenuKopi? menu = args is DataMenuKopi ? args : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Menu'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: menu == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 56,
                      color: skemaWarna.outline,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Data menu tidak tersedia.',
                      style: gayaTeks.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali ke Katalog'),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  menu.nama,
                                  style: gayaTeks.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Chip(
                                label: Text(
                                  menu.tersedia ? 'Tersedia' : 'Habis',
                                  style: gayaTeks.labelSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: menu.tersedia
                                        ? skemaWarna.onPrimaryContainer
                                        : skemaWarna.onErrorContainer,
                                  ),
                                ),
                                backgroundColor: menu.tersedia
                                    ? skemaWarna.primaryContainer
                                    : skemaWarna.errorContainer,
                                side: BorderSide.none,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            menu.kategori,
                            style: gayaTeks.bodyMedium?.copyWith(
                              color: skemaWarna.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            menu.harga,
                            style: gayaTeks.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: skemaWarna.primary,
                            ),
                          ),
                          const Divider(height: 24),
                          Text(
                            'Deskripsi Racikan',
                            style: gayaTeks.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            menu.deskripsi,
                            style: gayaTeks.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Kembali'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: menu.tersedia
                              ? () {
                                  Navigator.pushNamed(
                                    context,
                                    '/form-pesan',
                                    arguments: menu.nama,
                                  );
                                }
                              : null,
                          icon: const Icon(Icons.shopping_bag_outlined),
                          label: const Text('Pesan Menu Ini'),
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

// ============================================================================
// LAYAR 3: Form Pemesanan & Kustomisasi — Route: '/form-pesan' (F-02 & F-03)
// ============================================================================
class LayarFormPemesanan extends StatefulWidget {
  const LayarFormPemesanan({super.key});

  @override
  State<LayarFormPemesanan> createState() => _LayarFormPemesananState();
}

class _LayarFormPemesananState extends State<LayarFormPemesanan> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _namaPemesanController = TextEditingController();
  final TextEditingController _namaMenuController = TextEditingController();
  final TextEditingController _varianController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController(
    text: '1',
  );

  bool _sudahInisialisasiArgs = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_sudahInisialisasiArgs) {
      final Object? args = ModalRoute.of(context)?.settings.arguments;
      if (args is String && args.isNotEmpty) {
        _namaMenuController.text = args;
      }
      _sudahInisialisasiArgs = true;
    }
  }

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _namaMenuController.dispose();
    _varianController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  void _kirimPesanan(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final String pemesan = _namaPemesanController.text.trim();
    final String menu = _namaMenuController.text.trim();
    final String jumlah = _jumlahController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan ${jumlah}x "$menu" atas nama $pemesan dikirim (simulasi).',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pemesanan Kopi'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaPemesanController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pelanggan / Nomor Meja',
                  hintText: 'Contoh: Dimas - Meja 04',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama pelanggan atau nomor meja wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _namaMenuController,
                decoration: const InputDecoration(
                  labelText: 'Nama Menu yang Dipesan',
                  hintText: 'Contoh: Kopi Susu Gula Aren Generasi',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.local_cafe_outlined),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama menu wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _varianController,
                decoration: const InputDecoration(
                  labelText: 'Varian Suhu & Tingkat Gula',
                  hintText: 'Contoh: Ice - Less Sugar',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.tune_rounded),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Varian suhu dan tingkat gula wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _jumlahController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Jumlah Pesanan (Cup)',
                  hintText: 'Minimal 1',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.format_list_numbered_rounded),
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Jumlah pesanan wajib diisi.';
                  }
                  final int? angka = int.tryParse(value.trim());
                  if (angka == null || angka <= 0) {
                    return 'Jumlah pesanan harus berupa angka minimal 1.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => _kirimPesanan(context),
                icon: const Icon(Icons.send_rounded),
                label: const Text('Kirim Pesanan'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Batal & Kembali'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}