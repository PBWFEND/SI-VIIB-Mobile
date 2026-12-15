import 'package:flutter/material.dart';

void main() {
  runApp(const CatatanApp());
}

class CatatanApp extends StatelessWidget {
  const CatatanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APK Catatan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
        ),
        useMaterial3: true,
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final List<Map<String, String>> _daftarCatatan = [
    {
      'judul': 'Tugas Pemrograman',
      'kategori': 'Kuliah',
      'status': 'Belum selesai',
      'isi': 'Menyelesaikan tugas pemrograman Flutter.',
    },
    {
      'judul': 'Jadwal Bimbingan',
      'kategori': 'Akademik',
      'status': 'Selesai',
      'isi': 'Mengikuti jadwal bimbingan skripsi.',
    },
    {
      'judul': 'Ide Proyek Aplikasi',
      'kategori': 'Ide',
      'status': 'Belum selesai',
      'isi': 'Mengembangkan ide aplikasi pencatatan.',
    },
    {
      'judul': 'Belanja Mingguan',
      'kategori': 'Pribadi',
      'status': 'Selesai',
      'isi': 'Membeli kebutuhan mingguan.',
    },
  ];

  bool _modeCari = false;
  String _kataKunci = '';

  List<Map<String, String>> get _catatanTerfilter {
    if (_kataKunci.trim().isEmpty) return _daftarCatatan;
    return _daftarCatatan.where((catatan) {
      return catatan['judul']!
          .toLowerCase()
          .contains(_kataKunci.toLowerCase());
    }).toList();
  }

  void _tambahContohCatatan() {
    setState(() {
      _daftarCatatan.insert(0, {
        'judul': 'Catatan Baru',
        'kategori': 'Pribadi',
        'status': 'Belum selesai',
        'isi': 'Contoh catatan baru untuk demonstrasi antarmuka.',
      });
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Contoh catatan ditambahkan. Form lengkap dikembangkan pada tahap berikutnya.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final catatan = _catatanTerfilter;

    return Scaffold(
      appBar: AppBar(
        title: _modeCari
            ? TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Cari berdasarkan judul...',
                  border: InputBorder.none,
                ),
                onChanged: (nilai) {
                  setState(() => _kataKunci = nilai);
                },
              )
            : const Text(
                'APK Catatan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
        actions: [
          IconButton(
            tooltip: _modeCari ? 'Tutup pencarian' : 'Cari catatan',
            icon: Icon(_modeCari ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _modeCari = !_modeCari;
                _kataKunci = '';
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, Paizal!',
              style: tema.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Catat hal penting agar tidak terlupakan.',
              style: tema.textTheme.bodyMedium?.copyWith(
                color: tema.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _KartuRingkasan(
                    judul: 'Total Catatan',
                    angka: '${_daftarCatatan.length}',
                    ikon: Icons.note_alt_outlined,
                    warna: tema.colorScheme.primaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _KartuRingkasan(
                    judul: 'Belum Selesai',
                    angka:
                        '${_daftarCatatan.where((item) => item['status'] == 'Belum selesai').length}',
                    ikon: Icons.pending_actions,
                    warna: tema.colorScheme.secondaryContainer,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Daftar Catatan',
              style: tema.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: catatan.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.note_alt_outlined,
                            size: 56,
                            color: tema.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _kataKunci.isEmpty
                                ? 'Belum ada catatan'
                                : 'Catatan tidak ditemukan',
                            style: tema.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _kataKunci.isEmpty
                                ? 'Tekan tombol Tambah Catatan untuk memulai.'
                                : 'Coba gunakan kata kunci yang lain.',
                            textAlign: TextAlign.center,
                            style: tema.textTheme.bodyMedium?.copyWith(
                              color: tema.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: catatan.length,
                      itemBuilder: (context, index) {
                        final item = catatan[index];
                        final selesai = item['status'] == 'Selesai';
                        final warnaStatus = selesai
                            ? tema.colorScheme.tertiaryContainer
                            : tema.colorScheme.secondaryContainer;
                        final warnaTeksStatus = selesai
                            ? tema.colorScheme.onTertiaryContainer
                            : tema.colorScheme.onSecondaryContainer;

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: warnaStatus,
                              child: Icon(
                                selesai ? Icons.check : Icons.edit_note,
                                color: warnaTeksStatus,
                              ),
                            ),
                            title: Text(
                              item['judul']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(item['kategori']!),
                                  const Text('•'),
                                  Text(
                                    item['status']!,
                                    style: TextStyle(
                                      color: warnaTeksStatus,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahContohCatatan,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Catatan'),
      ),
    );
  }
}

class _KartuRingkasan extends StatelessWidget {
  const _KartuRingkasan({
    required this.judul,
    required this.angka,
    required this.ikon,
    required this.warna,
  });

  final String judul;
  final String angka;
  final IconData ikon;
  final Color warna;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(ikon, size: 28, color: tema.colorScheme.onPrimaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  angka,
                  style: tema.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(judul, style: tema.textTheme.labelMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
