
import 'package:flutter/material.dart';

import 'crud_lokal.dart';

// Identitas warna FasKampus.
const Color merahAkademik = Color(0xFFB21F32);
const Color merahGelap = Color(0xFF821526);
const Color latarFasKampus = Color(0xFFF7F7F9);
const Color teksUtama = Color(0xFF242936);
const Color teksSekunder = Color(0xFF777D89);

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final TextEditingController pencarianController =
      TextEditingController();

  String kataKunci = '';

  final List<Map<String, String>> daftarFasilitas = [
    {
      'nama': 'Aula Kampus',
      'lokasi': 'Gedung Utama',
      'jumlah': '100 orang',
      'kategori': 'Ruangan',
      'deskripsi': 'Untuk seminar, rapat, dan kegiatan mahasiswa.',
      'ikon': 'aula',
    },
    {
      'nama': 'Ruang Kelas',
      'lokasi': 'Gedung Perkuliahan',
      'jumlah': '40 orang',
      'kategori': 'Ruangan',
      'deskripsi': 'Untuk diskusi, rapat, dan kegiatan akademik.',
      'ikon': 'kelas',
    },
    {
      'nama': 'Laboratorium',
      'lokasi': 'Gedung Laboratorium',
      'jumlah': '30 orang',
      'kategori': 'Ruangan',
      'deskripsi': 'Untuk praktikum dan kegiatan pembelajaran.',
      'ikon': 'lab',
    },
    {
      'nama': 'Proyektor',
      'lokasi': 'Inventaris Kampus',
      'jumlah': '1 unit',
      'kategori': 'Peralatan',
      'deskripsi': 'Perangkat pendukung presentasi dan seminar.',
      'ikon': 'proyektor',
    },
    {
      'nama': 'Sound System',
      'lokasi': 'Inventaris Kampus',
      'jumlah': '1 set',
      'kategori': 'Peralatan',
      'deskripsi': 'Perangkat audio untuk kegiatan kampus.',
      'ikon': 'audio',
    },
    {
      'nama': 'Mikrofon',
      'lokasi': 'Inventaris Kampus',
      'jumlah': '1 unit',
      'kategori': 'Peralatan',
      'deskripsi': 'Mikrofon untuk pembicara dan acara kampus.',
      'ikon': 'mikrofon',
    },
    {
      'nama': 'Meja',
      'lokasi': 'Inventaris Kampus',
      'jumlah': 'Sesuai ketersediaan',
      'kategori': 'Peralatan',
      'deskripsi': 'Meja untuk mendukung kegiatan mahasiswa.',
      'ikon': 'meja',
    },
    {
      'nama': 'Kursi',
      'lokasi': 'Inventaris Kampus',
      'jumlah': 'Sesuai ketersediaan',
      'kategori': 'Peralatan',
      'deskripsi': 'Kursi untuk rapat dan kegiatan kampus.',
      'ikon': 'kursi',
    },
  ];

  List<Map<String, String>> get fasilitasTersaring {
    if (kataKunci.isEmpty) {
      return daftarFasilitas;
    }

    return daftarFasilitas.where((fasilitas) {
      final nama = fasilitas['nama']!.toLowerCase();
      final lokasi = fasilitas['lokasi']!.toLowerCase();
      final kategori = fasilitas['kategori']!.toLowerCase();

      return nama.contains(kataKunci) ||
          lokasi.contains(kataKunci) ||
          kategori.contains(kataKunci);
    }).toList();
  }

  @override
  void dispose() {
    pencarianController.dispose();
    super.dispose();
  }

  // Membuka satu halaman untuk mengelola pengajuan.
  Future<void> _bukaPengajuan() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanCrudLokal(),
      ),
    );
  }

  // Menentukan ikon berdasarkan jenis fasilitas.
  IconData _ikonFasilitas(String? jenis) {
    switch (jenis) {
      case 'aula':
        return Icons.meeting_room_outlined;
      case 'kelas':
        return Icons.school_outlined;
      case 'lab':
        return Icons.computer_outlined;
      case 'proyektor':
        return Icons.connected_tv_outlined;
      case 'audio':
        return Icons.speaker_outlined;
      case 'mikrofon':
        return Icons.mic_none_outlined;
      case 'meja':
        return Icons.table_restaurant_outlined;
      case 'kursi':
        return Icons.chair_outlined;
      default:
        return Icons.apartment_outlined;
    }
  }

  void _tampilkanInformasi() {
    showAboutDialog(
      context: context,
      applicationName: 'FasKampus',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.account_balance,
        color: merahAkademik,
        size: 40,
      ),
      children: const [
        Text(
          'FasKampus membantu mahasiswa mengajukan '
          'peminjaman fasilitas kampus secara praktis '
          'dan terorganisir.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final fasilitas = fasilitasTersaring;

    return Scaffold(
      backgroundColor: latarFasKampus,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: teksUtama,
        elevation: 0,
        scrolledUnderElevation: 1,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: merahAkademik,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.account_balance,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'FasKampus',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: teksUtama,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Tentang FasKampus',
            onPressed: _tampilkanInformasi,
            icon: const Icon(Icons.info_outline),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final lebarKonten =
                constraints.maxWidth > 800 ? 760.0 : double.infinity;

            return Center(
              child: SizedBox(
                width: lebarKonten,
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        24,
                        20,
                        12,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'LAYANAN FASILITAS KAMPUS',
                              style: TextStyle(
                                color: merahAkademik,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 9),
                            const Text(
                              'Selamat Datang di FasKampus',
                              style: TextStyle(
                                color: teksUtama,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Temukan fasilitas kampus dan ajukan '
                              'peminjaman untuk mendukung kegiatanmu.',
                              style: TextStyle(
                                color: teksSekunder,
                                fontSize: 14,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 22),

                            // Banner utama.
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    merahAkademik,
                                    merahGelap,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    right: -10,
                                    top: -10,
                                    child: Icon(
                                      Icons.account_balance,
                                      size: 115,
                                      color: Colors.white.withValues(
                                        alpha: 0.10,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Butuh fasilitas kampus?',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 19,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 7),
                                      const Text(
                                        'Ajukan peminjaman dengan mudah '
                                        'melalui FasKampus.',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 13,
                                          height: 1.5,
                                        ),
                                      ),
                                      const SizedBox(height: 18),
                                      FilledButton.icon(
                                        onPressed: _bukaPengajuan,
                                        style: FilledButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: merahAkademik,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 13,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.assignment_outlined,
                                          size: 19,
                                        ),
                                        label: const Text(
                                          'Pengajuan Saya',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 28),

                            // Judul daftar fasilitas.
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Fasilitas Kampus',
                                    style: TextStyle(
                                      color: teksUtama,
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${daftarFasilitas.length} fasilitas',
                                  style: const TextStyle(
                                    color: teksSekunder,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Pilih fasilitas sesuai kebutuhan kegiatanmu.',
                              style: TextStyle(
                                color: teksSekunder,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 15),

                            // Pencarian fasilitas.
                            TextField(
                              controller: pencarianController,
                              onChanged: (nilai) {
                                setState(() {
                                  kataKunci =
                                      nilai.toLowerCase().trim();
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Cari fasilitas...',
                                prefixIcon: const Icon(
                                  Icons.search,
                                  color: merahAkademik,
                                ),
                                suffixIcon: kataKunci.isNotEmpty
                                    ? IconButton(
                                        tooltip: 'Hapus pencarian',
                                        onPressed: () {
                                          pencarianController.clear();
                                          setState(() {
                                            kataKunci = '';
                                          });
                                        },
                                        icon: const Icon(Icons.close),
                                      )
                                    : null,
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 15,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: merahAkademik,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),

                    // Daftar fasilitas.
                    if (fasilitas.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 48,
                                  color: teksSekunder,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Fasilitas tidak ditemukan',
                                  style: TextStyle(
                                    color: teksUtama,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'Coba gunakan kata kunci lain.',
                                  style: TextStyle(
                                    color: teksSekunder,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          20,
                          0,
                          20,
                          20,
                        ),
                        sliver: SliverLayoutBuilder(
                          builder: (context, sliverConstraints) {
                            final lebar =
                                sliverConstraints.crossAxisExtent;
                            final jumlahKolom = lebar >= 620 ? 2 : 1;

                            return SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: jumlahKolom,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                mainAxisExtent: 142,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  final item = fasilitas[index];

                                  return _KartuFasilitas(
                                    nama: item['nama']!,
                                    lokasi: item['lokasi']!,
                                    jumlah: item['jumlah']!,
                                    kategori: item['kategori']!,
                                    deskripsi: item['deskripsi']!,
                                    ikon: _ikonFasilitas(item['ikon']),
                                  );
                                },
                                childCount: fasilitas.length,
                              ),
                            );
                          },
                        ),
                      ),

                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        0,
                        20,
                        28,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: _bukaPengajuan,
                                icon: const Icon(
                                  Icons.assignment_outlined,
                                ),
                                label: const Text('Lihat Pengajuan Saya'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: merahAkademik,
                                  side: const BorderSide(
                                    color: merahAkademik,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            const Divider(),
                            const SizedBox(height: 12),
                            const Text(
                              'FasKampus',
                              style: TextStyle(
                                color: teksUtama,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Layanan Peminjaman Fasilitas Kampus',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: teksSekunder,
                                fontSize: 11,
                              ),
                            ),
                          ],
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
    );
  }
}

// Kartu informasi fasilitas.
class _KartuFasilitas extends StatelessWidget {
  const _KartuFasilitas({
    required this.nama,
    required this.lokasi,
    required this.jumlah,
    required this.kategori,
    required this.deskripsi,
    required this.ikon,
  });

  final String nama;
  final String lokasi;
  final String jumlah;
  final String kategori;
  final String deskripsi;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFECEEF1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: merahAkademik.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              ikon,
              color: merahAkademik,
              size: 25,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  nama,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: teksUtama,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: teksSekunder,
                      size: 13,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        lokasi,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: teksSekunder,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  jumlah,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: teksSekunder,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 7),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    kategori,
                    style: const TextStyle(
                      color: teksSekunder,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
