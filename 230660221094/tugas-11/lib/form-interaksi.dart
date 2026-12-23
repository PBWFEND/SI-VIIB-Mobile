import 'package:flutter/material.dart';
import 'halaman-api.dart';
import 'halaman-integrasi.dart';
import 'halaman-gambar.dart';

// ======================================================
// KONFIGURASI APLIKASI
// ======================================================

class SipuskamApp extends StatelessWidget {
  const SipuskamApp({super.key});

  static const String routeHome = '/';
  static const String routeDetail = '/detail-buku';
  static const String routeAdd = '/tambah-buku';
  static const String routeApi = '/api';
  static const String routeIntegrasi = '/integrasi';
  static const String routeGambar = '/foto-sampul';

  static const Color navy = Color(0xFF173B67);
  static const Color blue = Color(0xFF2563EB);
  static const Color background = Color(0xFFF4F7FC);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIPUSKAM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: blue,
          primary: blue,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: navy,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E8F0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: blue, width: 1.5),
          ),
        ),
      ),
      initialRoute: routeHome,
      routes: {
        routeHome: (context) => const HalamanUtama(),
        routeDetail: (context) {
          final arguments = ModalRoute.of(context)?.settings.arguments;
          final Map<String, String>? buku =
              arguments is Map<String, String> ? arguments : null;

          return HalamanDetailBuku(buku: buku);
        },
        routeAdd: (context) => const HalamanTambahBuku(),
        routeApi: (context) => const HalamanApi(),
        routeIntegrasi: (context) => const HalamanIntegrasi(),

        // Route fitur perangkat Tugas 11
        routeGambar: (context) => const HalamanGambar(),
      },
    );
  }
}

// ======================================================
// HALAMAN UTAMA
// ======================================================

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final TextEditingController _searchController =
      TextEditingController();

  final List<Map<String, String>> _daftarBuku = [
    {
      'judul': 'Pemrograman Dart',
      'penulis': 'Andi Saputra',
      'kategori': 'Pemrograman',
      'status': 'Tersedia',
    },
    {
      'judul': 'Sistem Informasi',
      'penulis': 'Budi Raharjo',
      'kategori': 'Sistem Informasi',
      'status': 'Tersedia',
    },
    {
      'judul': 'Basis Data',
      'penulis': 'Siti Aminah',
      'kategori': 'Basis Data',
      'status': 'Dipinjam',
    },
    {
      'judul': 'Rekayasa Perangkat Lunak',
      'penulis': 'Rina Permata',
      'kategori': 'Perangkat Lunak',
      'status': 'Tersedia',
    },
  ];

  String _kataKunci = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _bukuTerfilter {
    final query = _kataKunci.trim().toLowerCase();

    if (query.isEmpty) return _daftarBuku;

    return _daftarBuku.where((buku) {
      return (buku['judul'] ?? '').toLowerCase().contains(query) ||
          (buku['penulis'] ?? '').toLowerCase().contains(query) ||
          (buku['kategori'] ?? '').toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _bukaFormTambah() async {
    final hasil = await Navigator.pushNamed(
      context,
      SipuskamApp.routeAdd,
    );

    if (!mounted) return;

    if (hasil is Map<String, String>) {
      setState(() {
        _daftarBuku.add(hasil);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Buku berhasil ditambahkan.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _bukaHalamanApi() {
    Navigator.pushNamed(context, SipuskamApp.routeApi);
  }

  void _bukaHalamanIntegrasi() {
    Navigator.pushNamed(context, SipuskamApp.routeIntegrasi);
  }

  // Membuka halaman kamera dan galeri Tugas 11
  void _bukaHalamanGambar() {
    Navigator.pushNamed(context, SipuskamApp.routeGambar);
  }

  @override
  Widget build(BuildContext context) {
    final totalBuku = _daftarBuku.length;
    final bukuTersedia = _daftarBuku
        .where((buku) => buku['status'] == 'Tersedia')
        .length;
    final bukuDipinjam = totalBuku - bukuTersedia;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor: Color(0xFFEAF1FF),
              child: Icon(
                Icons.local_library_rounded,
                color: SipuskamApp.blue,
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SIPUSKAM',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  'Perpustakaan Kampus',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Integrasi REST API',
            onPressed: _bukaHalamanApi,
            icon: const Icon(Icons.cloud_sync_rounded),
          ),
          IconButton(
            tooltip: 'Integrasi Dua Endpoint',
            onPressed: _bukaHalamanIntegrasi,
            icon: const Icon(Icons.hub_rounded),
          ),

          // Tombol kamera Tugas 11
          IconButton(
            tooltip: 'Ambil Foto Sampul Buku',
            onPressed: _bukaHalamanGambar,
            icon: const Icon(Icons.camera_alt_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                children: [
                  // HEADER SAMBUTAN
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          SipuskamApp.navy,
                          SipuskamApp.blue,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'SISTEM INFORMASI PERPUSTAKAAN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Selamat Datang di SIPUSKAM',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Temukan dan kelola koleksi buku '
                          'perpustakaan kampus dengan mudah.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            height: 1.5,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            const Icon(
                              Icons.menu_book_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '$totalBuku koleksi buku tercatat',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _SectionHeading(
                    title: 'Ringkasan Perpustakaan',
                    subtitle: 'Informasi koleksi buku saat ini',
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          icon: Icons.library_books_rounded,
                          value: '$totalBuku',
                          label: 'Total Buku',
                          color: SipuskamApp.blue,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.check_circle_rounded,
                          value: '$bukuTersedia',
                          label: 'Tersedia',
                          color: const Color(0xFF15966A),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.bookmark_added_rounded,
                          value: '$bukuDipinjam',
                          label: 'Dipinjam',
                          color: const Color(0xFFE59A28),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  const _SectionHeading(
                    title: 'Cari Koleksi Buku',
                    subtitle:
                        'Cari berdasarkan judul, penulis, atau kategori',
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _kataKunci = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Masukkan kata kunci...',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: SipuskamApp.blue,
                      ),
                      suffixIcon: _kataKunci.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _kataKunci = '';
                                });
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Daftar Buku',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: SipuskamApp.navy,
                        ),
                      ),
                      Text(
                        '${_bukuTerfilter.length} buku',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  if (_bukuTerfilter.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 42,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Buku tidak ditemukan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Coba gunakan kata kunci yang berbeda.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ..._bukuTerfilter.map((buku) {
                      return _BookCard(
                        buku: buku,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            SipuskamApp.routeDetail,
                            arguments: Map<String, String>.from(buku),
                          );
                        },
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormTambah,
        backgroundColor: SipuskamApp.blue,
        foregroundColor: Colors.white,
        elevation: 3,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Tambah Buku',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

// ======================================================
// KOMPONEN JUDUL BAGIAN
// ======================================================

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: SipuskamApp.navy,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}

// ======================================================
// KOMPONEN KARTU STATISTIK
// ======================================================

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFEAF0F7)),
      ),
      child: Column(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: SipuskamApp.navy,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// KOMPONEN KARTU BUKU
// ======================================================

class _BookCard extends StatelessWidget {
  const _BookCard({
    required this.buku,
    required this.onTap,
  });

  final Map<String, String> buku;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tersedia = buku['status'] == 'Tersedia';
    final statusColor = tersedia
        ? const Color(0xFF15966A)
        : const Color(0xFFE59A28);

    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFEAF0F7)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              Container(
                width: 53,
                height: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: SipuskamApp.blue,
                  size: 29,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      buku['judul'] ?? 'Judul tidak tersedia',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: SipuskamApp.navy,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      buku['penulis'] ?? '-',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.category_outlined,
                          size: 13,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            buku['kategori'] ?? '-',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 7),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      buku['status'] ?? '-',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.grey,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// HALAMAN DETAIL BUKU
// ======================================================

class HalamanDetailBuku extends StatelessWidget {
  const HalamanDetailBuku({
    super.key,
    required this.buku,
  });

  final Map<String, String>? buku;

  @override
  Widget build(BuildContext context) {
    if (buku == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Buku')),
        body: const Center(
          child: Text('Data buku tidak tersedia.'),
        ),
      );
    }

    final tersedia = buku!['status'] == 'Tersedia';
    final statusColor = tersedia
        ? const Color(0xFF15966A)
        : const Color(0xFFE59A28);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Buku',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Container(
                  width: 115,
                  height: 145,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF1FF),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: SipuskamApp.blue,
                    size: 65,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    buku!['judul'] ?? 'Judul tidak tersedia',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: SipuskamApp.navy,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  buku!['penulis'] ?? '-',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Informasi Buku',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: SipuskamApp.navy,
            ),
          ),
          const SizedBox(height: 10),
          _DetailRow(
            icon: Icons.person_outline_rounded,
            label: 'Penulis',
            value: buku!['penulis'] ?? '-',
          ),
          _DetailRow(
            icon: Icons.category_outlined,
            label: 'Kategori',
            value: buku!['kategori'] ?? '-',
          ),
          _DetailRow(
            icon: Icons.bookmark_outline_rounded,
            label: 'Status',
            value: buku!['status'] ?? '-',
            valueColor: statusColor,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Kembali ke Daftar Buku'),
            style: FilledButton.styleFrom(
              backgroundColor: SipuskamApp.blue,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// KOMPONEN INFORMASI DETAIL
// ======================================================

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFEAF0F7)),
      ),
      child: Row(
        children: [
          Icon(icon, color: SipuskamApp.blue),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: valueColor ?? SipuskamApp.navy,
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

// ======================================================
// HALAMAN TAMBAH BUKU
// ======================================================

class HalamanTambahBuku extends StatefulWidget {
  const HalamanTambahBuku({super.key});

  @override
  State<HalamanTambahBuku> createState() =>
      _HalamanTambahBukuState();
}

class _HalamanTambahBukuState extends State<HalamanTambahBuku> {
  final _formKey = GlobalKey<FormState>();

  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _kategoriController = TextEditingController();

  String _status = 'Tersedia';

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _kategoriController.dispose();
    super.dispose();
  }

  String? _wajibDiisi(String? value, String namaField) {
    if (value == null || value.trim().isEmpty) {
      return '$namaField wajib diisi.';
    }

    if (value.trim().length < 2) {
      return '$namaField minimal 2 karakter.';
    }

    return null;
  }

  void _simpanBuku() {
    if (!_formKey.currentState!.validate()) return;

    final bukuBaru = <String, String>{
      'judul': _judulController.text.trim(),
      'penulis': _penulisController.text.trim(),
      'kategori': _kategoriController.text.trim(),
      'status': _status,
    };

    Navigator.pop(context, bukuBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Buku',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    SipuskamApp.navy,
                    SipuskamApp.blue,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.library_add_rounded,
                    color: Colors.white,
                    size: 35,
                  ),
                  SizedBox(height: 13),
                  Text(
                    'Tambahkan Koleksi Buku',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Lengkapi informasi buku pada formulir berikut.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 23),
            const Text(
              'Informasi Buku',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: SipuskamApp.navy,
              ),
            ),
            const SizedBox(height: 15),
            _buildField(
              controller: _judulController,
              label: 'Judul Buku',
              hint: 'Masukkan judul buku',
              icon: Icons.menu_book_rounded,
              validator: (value) => _wajibDiisi(value, 'Judul buku'),
              action: TextInputAction.next,
            ),
            const SizedBox(height: 15),
            _buildField(
              controller: _penulisController,
              label: 'Nama Penulis',
              hint: 'Masukkan nama penulis',
              icon: Icons.person_outline_rounded,
              validator: (value) => _wajibDiisi(value, 'Nama penulis'),
              action: TextInputAction.next,
            ),
            const SizedBox(height: 15),
            _buildField(
              controller: _kategoriController,
              label: 'Kategori',
              hint: 'Masukkan kategori buku',
              icon: Icons.category_outlined,
              validator: (value) => _wajibDiisi(value, 'Kategori'),
              action: TextInputAction.done,
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: const InputDecoration(
                labelText: 'Status Ketersediaan',
                prefixIcon: Icon(Icons.bookmark_outline_rounded),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Tersedia',
                  child: Text('Tersedia'),
                ),
                DropdownMenuItem(
                  value: 'Dipinjam',
                  child: Text('Dipinjam'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _status = value;
                  });
                }
              },
            ),
            const SizedBox(height: 25),
            FilledButton.icon(
              onPressed: _simpanBuku,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Simpan Buku'),
              style: FilledButton.styleFrom(
                backgroundColor: SipuskamApp.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    required TextInputAction action,
  }) {
    return TextFormField(
      controller: controller,
      textInputAction: action,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
      ),
    );
  }
}