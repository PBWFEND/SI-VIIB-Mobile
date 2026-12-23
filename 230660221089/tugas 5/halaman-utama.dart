import 'package:flutter/material.dart';

void main() {
  runApp(const LabKitApp());
}

class LabKitApp extends StatelessWidget {
  const LabKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile',
      debugShowCheckedModeBanner: false,
      // Tema terpusat menggunakan ColorScheme.fromSeed dan Material 3
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanUtamaKatalog(),
    );
  }
}

class HalamanUtamaKatalog extends StatelessWidget {
  const HalamanUtamaKatalog({super.key});

  // Data inventaris alat laboratorium (ubah menjadi [] untuk menguji keadaan kosong)
  final daftarAlat = const [
    {
      'nama': 'Laptop Dell XPS 13',
      'kategori': 'Komputer & Laptop',
      'status': 'Tersedia',
    },
    {
      'nama': 'Proyektor Epson EB-X400',
      'kategori': 'Multimedia',
      'status': 'Dipinjam',
    },
    {
      'nama': 'Cable Tester RJ45',
      'kategori': 'Jaringan Komputer',
      'status': 'Tersedia',
    },
    {
      'nama': 'Arduino Uno Starter Kit',
      'kategori': 'IoT & Hardware',
      'status': 'Perbaikan',
    },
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
          // Header ringkasan katalog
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
                    const SizedBox(height: 2),
                    Text(
                      'Cek ketersediaan alat sebelum meminjam',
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

          // Daftar alat atau keadaan kosong (Empty State)
          Expanded(
            child: daftarAlat.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 64,
                          color: colorScheme.outline,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Belum ada data alat laboratorium',
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Daftar inventaris akan tampil di sini.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12.0),
                    itemCount: daftarAlat.length,
                    itemBuilder: (context, index) {
                      final alat = daftarAlat[index];
                      final status = alat['status']!;
                      final isTersedia = status == 'Tersedia';

                      return Card(
                        elevation: 1,
                        margin: const EdgeInsets.symmetric(vertical: 6.0),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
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
                            alat['nama']!,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              alat['kategori']!,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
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
                              status,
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
      // Satu aksi utama tanpa Navigator (navigasi dibahas pada Pertemuan 6)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Formulir pengajuan peminjaman siap dibuka.'),
              duration: Duration(seconds: 2),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Pinjam Alat'),
      ),
    );
  }
}
