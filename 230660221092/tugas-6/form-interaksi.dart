import 'package:flutter/material.dart';

void main() {
  runApp(const LabKitApp());
}

// Model data sederhana untuk pengiriman arguments antarlayar
class AlatLab {
  final String nama;
  final String kategori;
  final String status;
  final String spesifikasi;

  const AlatLab({
    required this.nama,
    required this.kategori,
    required this.status,
    required this.spesifikasi,
  });
}

class LabKitApp extends StatelessWidget {
  const LabKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Pendaftaran route bernama secara terpusat
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanUtamaKatalog(),
        '/detail': (context) => const HalamanDetailAlat(),
        '/form': (context) => const HalamanFormPeminjaman(),
      },
    );
  }
}

// ============================================================================
// 1. LAYAR UTAMA: KATALOG ALAT (route: '/')
// ============================================================================
class HalamanUtamaKatalog extends StatelessWidget {
  const HalamanUtamaKatalog({super.key});

  final List<AlatLab> daftarAlat = const [
    AlatLab(
      nama: 'Laptop Dell XPS 13',
      kategori: 'Komputer & Laptop',
      status: 'Tersedia',
      spesifikasi: 'Intel Core i7, RAM 16GB, SSD 512GB — Unit Lab 01',
    ),
    AlatLab(
      nama: 'Proyektor Epson EB-X400',
      kategori: 'Multimedia',
      status: 'Dipinjam',
      spesifikasi: '3300 Lumens, Resolusi XGA, Kabel HDMI — Unit Lab 02',
    ),
    AlatLab(
      nama: 'Cable Tester RJ45',
      kategori: 'Jaringan Komputer',
      status: 'Tersedia',
      spesifikasi: 'Penguji konektivitas kabel UTP/STP RJ45 & RJ11',
    ),
    AlatLab(
      nama: 'Arduino Uno Starter Kit',
      kategori: 'IoT & Hardware',
      status: 'Perbaikan',
      spesifikasi: 'Board Arduino Uno R3, Breadboard, Sensor & Kabel Jumper',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Alat Laboratorium'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daftar Inventaris Lab',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Ketuk kartu untuk melihat detail alat',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                Chip(
                  avatar: Icon(
                    Icons.inventory_2_outlined,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                  label: Text('${daftarAlat.length} Alat'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12.0),
              itemCount: daftarAlat.length,
              itemBuilder: (context, index) {
                final alat = daftarAlat[index];
                final isTersedia = alat.status == 'Tersedia';

                return Card(
                  elevation: 1,
                  margin: const EdgeInsets.symmetric(vertical: 6.0),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 8.0,
                    ),
                    // Navigasi maju ke '/detail' sambil mengirim arguments
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/detail',
                        arguments: alat,
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: isTersedia
                          ? colorScheme.primaryContainer
                          : colorScheme.errorContainer,
                      child: Icon(
                        isTersedia
                            ? Icons.check_circle_outline
                            : Icons.schedule_outlined,
                        color: isTersedia
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onErrorContainer,
                      ),
                    ),
                    title: Text(
                      alat.nama,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      alat.kategori,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 4.0,
                      ),
                      decoration: BoxDecoration(
                        color: isTersedia
                            ? colorScheme.primaryContainer
                            : colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Text(
                        alat.status,
                        style: textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isTersedia
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSecondaryContainer,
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
      // Navigasi maju ke '/form'
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/form');
        },
        icon: const Icon(Icons.add),
        label: const Text('Pinjam Alat'),
      ),
    );
  }
}

// ============================================================================
// 2. LAYAR DETAIL ALAT (route: '/detail' — Read-Only dengan Pemeriksaan Arguments)
// ============================================================================
class HalamanDetailAlat extends StatelessWidget {
  const HalamanDetailAlat({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Membaca arguments dengan pemeriksaan tipe 'is' dan cabang null
    final args = ModalRoute.of(context)?.settings.arguments;
    final AlatLab? alat = args is AlatLab ? args : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Alat Laboratorium'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: alat == null
          // Cabang jika arguments kosong/tidak valid
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: colorScheme.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Data alat tidak tersedia.',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Silakan kembali ke halaman katalog dan pilih salah satu alat.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali ke Katalog'),
                    ),
                  ],
                ),
              ),
            )
          // Tampilan detail jika data tersedia
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    elevation: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Chip(label: Text(alat.kategori)),
                              Chip(
                                backgroundColor: alat.status == 'Tersedia'
                                    ? colorScheme.primaryContainer
                                    : colorScheme.secondaryContainer,
                                label: Text(
                                  alat.status,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            alat.nama,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Divider(),
                          const SizedBox(height: 12),
                          Text(
                            'Spesifikasi & Kelengkapan:',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            alat.spesifikasi,
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (alat.status == 'Tersedia')
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/form',
                            arguments: alat,
                          );
                        },
                        icon: const Icon(Icons.assignment_add),
                        label: const Text('Ajukan Peminjaman Alat Ini'),
                      ),
                    ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

// ============================================================================
// 3. LAYAR FORM PEMINJAMAN (route: '/form' — StatefulWidget dengan Validasi)
// ============================================================================
class HalamanFormPeminjaman extends StatefulWidget {
  const HalamanFormPeminjaman({super.key});

  @override
  State<HalamanFormPeminjaman> createState() => _HalamanFormPeminjamanState();
}

class _HalamanFormPeminjamanState extends State<HalamanFormPeminjaman> {
  final _formKey = GlobalKey<FormState>();

  final _namaAlatController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _durasiController = TextEditingController();
  final _keperluanController = TextEditingController();

  bool _sudahInisialisasiArgs = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_sudahInisialisasiArgs) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is AlatLab) {
        _namaAlatController.text = args.nama;
      }
      _sudahInisialisasiArgs = true;
    }
  }

  @override
  void dispose() {
    // Membersihkan seluruh controller untuk mencegah kebocoran memori
    _namaAlatController.dispose();
    _tanggalController.dispose();
    _durasiController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  void _kirimPengajuan() {
    // 1. Validasi form terlebih dahulu
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 2. Baca input yang sudah bersih
    final namaAlat = _namaAlatController.text.trim();
    final tanggal = _tanggalController.text.trim();

    // 3. Tampilkan feedback SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pengajuan pinjam "$namaAlat" pada $tanggal berhasil dikirim (simulasi).',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // 4. Kembali ke halaman utama
    Navigator.popUntil(context, ModalRoute.withName('/'));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pengajuan Peminjaman'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            TextFormField(
              controller: _namaAlatController,
              decoration: const InputDecoration(
                labelText: 'Nama Alat Laboratorium',
                hintText: 'Contoh: Laptop Dell XPS 13',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.devices),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama alat wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Peminjaman',
                hintText: 'Contoh: 22 Oktober 2026',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Tanggal peminjaman wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _durasiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Durasi Peminjaman (Jam)',
                hintText: 'Contoh: 2',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Durasi peminjaman wajib diisi.';
                }
                final angka = int.tryParse(value.trim());
                if (angka == null || angka <= 0) {
                  return 'Durasi harus berupa angka lebih dari 0.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _keperluanController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keperluan Peminjaman',
                hintText: 'Contoh: Praktikum Pemrograman Aplikasi Bergerak',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Keperluan peminjaman wajib diisi.';
                }
                if (value.trim().length < 5) {
                  return 'Keterangan keperluan minimal 5 karakter.';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _kirimPengajuan,
              icon: const Icon(Icons.send),
              label: const Text('Kirim Pengajuan'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}