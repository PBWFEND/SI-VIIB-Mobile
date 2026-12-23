import 'package:flutter/material.dart';

void main() {
  runApp(const LaboratoriumApp());
}

class LaboratoriumApp extends StatelessWidget {
  const LaboratoriumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab Resource Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanKatalogAlat(),
    );
  }
}

class HalamanKatalogAlat extends StatelessWidget {
  const HalamanKatalogAlat({super.key});

  // Data statis minimal 4 entri sesuai domain SI Lab Komputer
  final List> daftarAlat = const [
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Alat Laboratorium'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Layout 1: Padding & Row untuk ringkasan header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Daftar Inventaris',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Pilih alat yang akan dipinjam',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Chip(
                  avatar: const Icon(Icons.inventory_2, size: 16),
                  label: Text('${daftarAlat.length} Alat'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Layout 2 & 3: Expanded + ListView.builder (mencegah overflow di Column)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12.0),
              itemCount: daftarAlat.length,
              itemBuilder: (context, index) {
                final item = daftarAlat[index];
                final bool isTersedia = item['status'] == 'Tersedia';

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              isTersedia ? Colors.teal.shade50 : Colors.red.shade50,
                          child: Icon(
                            isTersedia ? Icons.check_circle : Icons.cancel,
                            color: isTersedia ? Colors.teal : Colors.red,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['nama']!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['kategori']!,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isTersedia ? Colors.teal.shade100 : Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item['status']!,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isTersedia
                                  ? Colors.teal.shade900
                                  : Colors.orange.shade900,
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Pinjam Alat'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
    );
  }
}