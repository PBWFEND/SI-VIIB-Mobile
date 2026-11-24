import 'package:flutter/material.dart';

import 'services/keamanan_service.dart';
import 'validators/pengajuan_validator.dart';

void main() {
  runApp(const LabKitKeamananApp());
}

class LabKitKeamananApp extends StatelessWidget {
  const LabKitKeamananApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — Validasi & Keamanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanValidasiPengajuan(),
    );
  }
}

class HalamanValidasiPengajuan extends StatefulWidget {
  const HalamanValidasiPengajuan({super.key});

  @override
  State<HalamanValidasiPengajuan> createState() =>
      _HalamanValidasiPengajuanState();
}

class _HalamanValidasiPengajuanState extends State<HalamanValidasiPengajuan> {
  final _formKey = GlobalKey<FormState>();
  final TokenStorage _tokenStorage = SimulasiSecureTokenStorage();

  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _alatController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _durasiController = TextEditingController();

  bool _sesiAktif = false;
  String? _statusPengiriman;

  @override
  void initState() {
    super.initState();
    _aktifkanSesiSimulasi();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _alatController.dispose();
    _tanggalController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  Future<void> _aktifkanSesiSimulasi() async {
    // Token dibuat secara dinamis saat sesi dimulai, tidak di-hardcode sebagai kredensial nyata
    final tokenSesiSementara =
        'session_${DateTime.now().millisecondsSinceEpoch}';
    await _tokenStorage.simpan(tokenSesiSementara);
    final cekToken = await _tokenStorage.baca();
    if (!mounted) return;
    setState(() {
      _sesiAktif = cekToken != null;
    });
  }

  Future<void> _logoutDanHapusToken() async {
    await _tokenStorage.hapus();
    final cekToken = await _tokenStorage.baca();
    if (!mounted) return;
    setState(() {
      _sesiAktif = cekToken != null;
      _statusPengiriman = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Logout berhasil: token sesi telah dihapus dari penyimpanan.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _kirimPengajuanTervalidasi() async {
    // 1. Jalankan seluruh validator client sebelum memproses request
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Periksa kembali kolom yang bertanda merah sebelum mengirim.',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // 2. Periksa keberadaan token sesi
    final token = await _tokenStorage.baca();
    if (!mounted) return;
    if (token == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(KeamananService.formatPesanErrorAman(401)),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // 3. Periksa protokol HTTPS pada endpoint tujuan
    final isHttps =
        KeamananService.validasiEndpointHttps(KeamananService.endpointPengajuan);
    if (!isHttps) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Koneksi dibatalkan: endpoint wajib menggunakan protokol HTTPS.',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _statusPengiriman =
          'Pengajuan alat "${_alatController.text.trim()}" atas nama ${_namaController.text.trim()} (${_tanggalController.text.trim()}, ${_durasiController.text.trim()} jam) lolos seluruh validasi client dan siap dikirim melalui HTTPS.';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Validasi berhasil! Data aman untuk dikirim ke server.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isHttps =
        KeamananService.validasiEndpointHttps(KeamananService.endpointPengajuan);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Validasi & Keamanan LabKit'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            tooltip: _sesiAktif ? 'Logout & Hapus Token' : 'Login Sesi',
            onPressed:
                _sesiAktif ? _logoutDanHapusToken : _aktifkanSesiSimulasi,
            icon: Icon(_sesiAktif ? Icons.logout : Icons.login),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Kartu status keamanan sesi dan HTTPS
            Card(
              color: _sesiAktif
                  ? colorScheme.primaryContainer
                  : colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _sesiAktif ? Icons.verified_user : Icons.gpp_bad,
                          color: _sesiAktif
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onErrorContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _sesiAktif
                                ? 'Status Sesi: Token Aktif (Terlindungi & Tidak Dicetak ke Log)'
                                : 'Status Sesi: Tidak Ada Token (Silakan Login Ulang)',
                            style: textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: _sesiAktif
                                  ? colorScheme.onPrimaryContainer
                                  : colorScheme.onErrorContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Protokol Endpoint: ${isHttps ? "HTTPS Terenkripsi" : "HTTP Tidak Aman"}',
                      style: textTheme.bodySmall?.copyWith(
                        color: _sesiAktif
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onErrorContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Formulir Pengajuan Peminjaman Tervalidasi',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemohon',
                hintText: 'Contoh: Cecilia Erisca',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: PengajuanValidator.validasiNama,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Mahasiswa',
                hintText: 'Contoh: cecilia@student.unsap.ac.id',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: PengajuanValidator.validasiEmail,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _alatController,
              decoration: const InputDecoration(
                labelText: 'Nama Alat Laboratorium',
                hintText: 'Contoh: Laptop Dell XPS 13',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.devices),
              ),
              validator: PengajuanValidator.validasiNamaAlat,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Peminjaman (YYYY-MM-DD)',
                hintText: 'Contoh: 2026-12-05',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
              validator: PengajuanValidator.validasiTanggalPinjam,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _durasiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Durasi Peminjaman (1 - 8 Jam)',
                hintText: 'Contoh: 2',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer_outlined),
              ),
              validator: PengajuanValidator.validasiDurasiJam,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _kirimPengajuanTervalidasi,
              icon: const Icon(Icons.security),
              label: const Text('Validasi & Kirim Pengajuan'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed:
                  _sesiAktif ? _logoutDanHapusToken : _aktifkanSesiSimulasi,
              icon: Icon(_sesiAktif ? Icons.logout : Icons.login),
              label: Text(
                _sesiAktif
                    ? 'Uji Logout (Hapus Token Sesi)'
                    : 'Aktifkan Kembali Sesi Login',
              ),
            ),
            if (_statusPengiriman != null) ...[
              const SizedBox(height: 16),
              Card(
                color: colorScheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Text(
                    _statusPengiriman!,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}