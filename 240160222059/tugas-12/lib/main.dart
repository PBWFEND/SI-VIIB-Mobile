// Bantuan: Gemini — antarmuka validasi input dan keamanan praktis Generasi Coffee
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'services/keamanan_sesi_service.dart';
import 'validators/pesanan_validator.dart';

void main() {
  runApp(const GenerasiCoffeeSecurityApp());
}

// Alias agar test/widget_test.dart bawaan Flutter tidak memunculkan error
class MyApp extends GenerasiCoffeeSecurityApp {
  const MyApp({super.key});
}

class GenerasiCoffeeSecurityApp extends StatelessWidget {
  const GenerasiCoffeeSecurityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — Validasi & Keamanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const HalamanPemesananAman(),
    );
  }
}

class HalamanPemesananAman extends StatefulWidget {
  const HalamanPemesananAman({super.key});

  @override
  State<HalamanPemesananAman> createState() => _HalamanPemesananAmanState();
}

class _HalamanPemesananAmanState extends State<HalamanPemesananAman> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final KeamananSesiService _keamananService = KeamananSesiService();

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mejaController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController(
    text: '1',
  );
  final TextEditingController _tanggalController = TextEditingController();

  bool _sesiAktif = false;
  bool _izinKameraDiminta = false;
  String _statusPengiriman = 'Belum ada transaksi dikirim.';

  @override
  void initState() {
    super.initState();
    final DateTime sekarang = DateTime.now();
    _tanggalController.text =
        '${sekarang.year}-${sekarang.month.toString().padLeft(2, '0')}-${sekarang.day.toString().padLeft(2, '0')}';
    _inisialisasiSesi();
  }

  Future<void> _inisialisasiSesi() async {
    await _keamananService.mulaiSesiSimulasi('pelanggan');
    final bool aktif = await _keamananService.apakahSesiAktif();
    if (!mounted) return;
    setState(() {
      _sesiAktif = aktif;
    });
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _mejaController.dispose();
    _jumlahController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  Future<void> _toggleSesiLoginLogout() async {
    if (_sesiAktif) {
      await _keamananService.logoutDanHapusSesi();
      if (!mounted) return;
      setState(() {
        _sesiAktif = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Logout berhasil: token sesi telah dihapus dari storage.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      await _keamananService.mulaiSesiSimulasi('pelanggan');
      if (!mounted) return;
      setState(() {
        _sesiAktif = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sesi aktif dibuat melalui jalur terenkripsi HTTPS.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _mintaIzinKameraKontekstual() {
    setState(() {
      _izinKameraDiminta = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Prinsip Least Privilege: Izin kamera hanya diminta saat fitur lampiran bukti ditekan.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _kirimPesananTervalidasi() {
    // 1. Pemeriksaan status sesi otorisasi (simulasi 401 jika belum login)
    if (!_sesiAktif) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Akses ditolak (401): Sesi telah berakhir. Silakan aktifkan sesi login terlebih dahulu.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // 2. Jalankan seluruh validator client pada Form
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Periksa kembali kolom yang bertanda merah.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // 3. Pastikan endpoint tujuan menggunakan HTTPS
    const String endpointOrder = '${KeamananSesiService.baseUrlApi}/orders';
    if (!_keamananService.apakahEndpointHttps(endpointOrder)) {
      setState(() {
        _statusPengiriman = 'Diblokir: Endpoint wajib menggunakan HTTPS.';
      });
      return;
    }

    final String namaBersih = _namaController.text.trim();
    final String jumlahBersih = _jumlahController.text.trim();
    final String tanggalBersih = _tanggalController.text.trim();

    setState(() {
      _statusPengiriman =
          'Tervalidasi & dikirim via HTTPS: ${jumlahBersih}x Kopi Susu Gula Aren atas nama $namaBersih untuk tanggal $tanggalBersih.';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pesanan valid dan berhasil dikirim melalui HTTPS.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee — Validasi & Security'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
        actions: [
          TextButton.icon(
            onPressed: _toggleSesiLoginLogout,
            icon: Icon(
              _sesiAktif ? Icons.logout_rounded : Icons.login_rounded,
              color: skemaWarna.onPrimaryContainer,
            ),
            label: Text(
              _sesiAktif ? 'Logout' : 'Login Sesi',
              style: TextStyle(color: skemaWarna.onPrimaryContainer),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Banner Status Keamanan Sesi & HTTPS
          Card(
            color: _sesiAktif
                ? skemaWarna.secondaryContainer
                : skemaWarna.errorContainer,
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  Icon(
                    _sesiAktif
                        ? Icons.verified_user_rounded
                        : Icons.gpp_bad_rounded,
                    color: _sesiAktif
                        ? skemaWarna.onSecondaryContainer
                        : skemaWarna.onErrorContainer,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _sesiAktif
                              ? 'Sesi Terotentikasi • Jalur HTTPS Aktif'
                              : 'Sesi Kosong (Token Dihapus)',
                          style: gayaTeks.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: _sesiAktif
                                ? skemaWarna.onSecondaryContainer
                                : skemaWarna.onErrorContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Token tidak dicetak ke log maupun layar. Tekan Logout di kanan atas untuk menguji penghapusan token.',
                          style: gayaTeks.bodySmall?.copyWith(
                            color: _sesiAktif
                                ? skemaWarna.onSecondaryContainer
                                : skemaWarna.onErrorContainer,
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

          // Form Pemesanan dengan 5 Validator Ketat
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Pelanggan (3-60 karakter)',
                    hintText: 'Contoh: Gilang Nugraha',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: PesananValidator.validasiNamaPelanggan,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email Pengiriman Struk Digital',
                    hintText: 'Contoh: gilang@kampus.ac.id',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: PesananValidator.validasiEmailStruk,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _mejaController,
                  decoration: const InputDecoration(
                    labelText: 'Nomor Meja / Take Away',
                    hintText: 'Contoh: Meja 04',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.table_restaurant_outlined),
                  ),
                  validator: PesananValidator.validasiNomorMeja,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _jumlahController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah Cup (Rentang 1 - 20)',
                    hintText: 'Masukkan angka 1 sampai 20',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.local_cafe_outlined),
                  ),
                  validator: PesananValidator.validasiJumlahCup,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _tanggalController,
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Ambil (YYYY-MM-DD, maks +7 hari)',
                    hintText: 'Contoh: 2026-12-12',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  validator: PesananValidator.validasiTanggalAmbil,
                ),
                const SizedBox(height: 14),

                // Contoh Least Privilege Permission (hanya diminta saat tombol ditekan)
                OutlinedButton.icon(
                  onPressed: _mintaIzinKameraKontekstual,
                  icon: Icon(
                    _izinKameraDiminta
                        ? Icons.check_circle_outline
                        : Icons.camera_alt_outlined,
                  ),
                  label: Text(
                    _izinKameraDiminta
                        ? 'Izin Kamera Diminta Saat Fitur Digunakan'
                        : 'Lampirkan Foto Bukti QRIS (Least Privilege)',
                  ),
                ),
                const SizedBox(height: 16),

                FilledButton.icon(
                  onPressed: _kirimPesananTervalidasi,
                  icon: const Icon(Icons.lock_outline_rounded),
                  label: const Text('Validasi & Kirim Pesanan Aman'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Ringkasan Hasil Pemeriksaan
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status Verifikasi Transaksi:',
                    style: gayaTeks.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _statusPengiriman,
                    style: gayaTeks.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}