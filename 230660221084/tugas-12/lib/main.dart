// Tugas 12 — Validasi Input dan Keamanan Praktis (Usaha Mikro Dimsum Mentai - Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'services/keamanan_sesi_service.dart';
import 'validators/pesanan_validator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — Validasi & Keamanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HalamanPemesananAmanPage(),
    );
  }
}

enum _StatusIzinKamera {
  belumDiminta,
  diizinkan,
  ditolak,
}

class _OpsiSimulasiLampiran {
  const _OpsiSimulasiLampiran({
    required this.label,
    required this.namaFile,
    required this.ukuranBytes,
  });

  final String label;
  final String namaFile;
  final int ukuranBytes;
}

/// Halaman utama yang menerapkan validasi berlapis pada form pemesanan,
/// kebijakan HTTPS, siklus token sesi (simpan & hapus saat logout),
/// serta prinsip least privilege untuk permission kamera.
class HalamanPemesananAmanPage extends StatefulWidget {
  const HalamanPemesananAmanPage({super.key});

  @override
  State<HalamanPemesananAmanPage> createState() =>
      _HalamanPemesananAmanPageState();
}

class _HalamanPemesananAmanPageState extends State<HalamanPemesananAmanPage> {
  final _formKey = GlobalKey<FormState>();
  final SimulasiSecureTokenStorage _tokenStorage = SimulasiSecureTokenStorage();

  final _namaController = TextEditingController();
  final _waController = TextEditingController();
  final _emailController = TextEditingController();
  final _porsiController = TextEditingController(text: '2');
  late final TextEditingController _tanggalController;

  static const List<_OpsiSimulasiLampiran> _opsiLampiran = [
    _OpsiSimulasiLampiran(
      label: 'Valid: bukti_transfer_qris.jpg (420 KB)',
      namaFile: 'bukti_transfer_qris.jpg',
      ukuranBytes: 420 * 1024,
    ),
    _OpsiSimulasiLampiran(
      label: 'Tidak Valid (Format): dokumen_tagihan.pdf (1.1 MB)',
      namaFile: 'dokumen_tagihan.pdf',
      ukuranBytes: 1100 * 1024,
    ),
    _OpsiSimulasiLampiran(
      label: 'Tidak Valid (Ukuran > 5 MB): foto_resolusi_tinggi.png (7.5 MB)',
      namaFile: 'foto_resolusi_tinggi.png',
      ukuranBytes: 7680 * 1024,
    ),
  ];

  _OpsiSimulasiLampiran _lampiranDipilih = _opsiLampiran[0];
  String? _errorLampiran;

  _StatusIzinKamera _statusIzinKamera = _StatusIzinKamera.belumDiminta;
  String _statusSesiText = 'Memeriksa sesi...';
  bool _sesiAktif = false;
  String? _ringkasanSubmitBerhasil;

  @override
  void initState() {
    super.initState();
    final besok = DateTime.now().add(const Duration(days: 1));
    final formatTanggal =
        '${besok.year.toString().padLeft(4, '0')}-${besok.month.toString().padLeft(2, '0')}-${besok.day.toString().padLeft(2, '0')}';
    _tanggalController = TextEditingController(text: formatTanggal);
    _inisialisasiSesiSimulasi();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _waController.dispose();
    _emailController.dispose();
    _porsiController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  Future<void> _inisialisasiSesiSimulasi() async {
    // Menyimpan token sesi runtime sementara (bukan hardcoded secret di kode)
    final tokenSesiSementara =
        'sesi_runtime_${DateTime.now().millisecondsSinceEpoch}';
    await _tokenStorage.simpan(tokenSesiSementara);
    final teks = await _tokenStorage.statusSesiAman();
    if (!mounted) return;
    setState(() {
      _sesiAktif = true;
      _statusSesiText = teks;
    });
  }

  Future<void> _logoutDanHapusToken() async {
    await _tokenStorage.hapus();
    final teks = await _tokenStorage.statusSesiAman();
    if (!mounted) return;
    setState(() {
      _sesiAktif = false;
      _statusSesiText = teks;
      _ringkasanSubmitBerhasil = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Logout berhasil: token sesi telah dihapus dari penyimpanan aman.',
        ),
      ),
    );
  }

  /// Prinsip Least Privilege: permission kamera hanya diminta saat fitur foto dipakai.
  Future<void> _mintaIzinKameraSaatDibutuhkan() async {
    final izinkan = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Izin Kamera Diperlukan'),
        content: const Text(
          'Kumo Mentai memerlukan akses kamera hanya saat Anda ingin memotret bukti transfer QRIS atau patokan alamat pengantaran.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Tolak Izin'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Izinkan Kamera'),
          ),
        ],
      ),
    );

    if (!mounted || izinkan == null) return;
    setState(() {
      _statusIzinKamera = izinkan
          ? _StatusIzinKamera.diizinkan
          : _StatusIzinKamera.ditolak;
    });
  }

  void _kirimPesananTervalidasi() {
    final validasiFormLulus = _formKey.currentState?.validate() ?? false;
    final hasilValidasiFile = PesananValidator.validasiLampiranFoto(
      namaFile: _lampiranDipilih.namaFile,
      ukuranBytes: _lampiranDipilih.ukuranBytes,
    );

    setState(() {
      _errorLampiran = hasilValidasiFile;
      _ringkasanSubmitBerhasil = null;
    });

    if (!validasiFormLulus || hasilValidasiFile != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).colorScheme.error,
          content: const Text(
            'Validasi gagal. Perbaiki kolom yang ditandai merah sebelum mengirim.',
          ),
        ),
      );
      return;
    }

    const endpoint = KebijakanKeamananApi.endpointPesananProduction;
    if (!KebijakanKeamananApi.adalahEndpointHttps(endpoint)) {
      setState(() {
        _errorLampiran = KebijakanKeamananApi.sanitasiPesanError(
          Exception('Endpoint tidak menggunakan HTTPS terenkripsi.'),
        );
      });
      return;
    }

    setState(() {
      _ringkasanSubmitBerhasil =
          'Seluruh 6 aturan validasi client lulus! Siap dikirim melalui HTTPS ($endpoint) untuk pemesan "${_namaController.text.trim()}" sebanyak ${_porsiController.text.trim()} porsi pada ${_tanggalController.text.trim()}.';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Validasi client berhasil dan kebijakan HTTPS terverifikasi.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    const endpoint = KebijakanKeamananApi.endpointPesananProduction;
    final isHttps = KebijakanKeamananApi.adalahEndpointHttps(endpoint);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.verified_user_outlined, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai — Validasi & Aman',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Kartu Status Keamanan (HTTPS, Token Storage, Least Privilege Permission)
            Card(
              color: colorScheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pemeriksaan Keamanan Sesi & Transportasi Data',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          isHttps ? Icons.lock_outline : Icons.lock_open,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Protokol API: ${isHttps ? "HTTPS Terenkripsi (Valid)" : "HTTP Tidak Aman"}',
                            style: textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Status Token: $_statusSesiText',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (_sesiAktif)
                          OutlinedButton.icon(
                            onPressed: _logoutDanHapusToken,
                            icon: const Icon(Icons.logout, size: 18),
                            label: const Text('Logout & Hapus Token'),
                          )
                        else
                          FilledButton.tonalIcon(
                            onPressed: _inisialisasiSesiSimulasi,
                            icon: const Icon(Icons.login, size: 18),
                            label: const Text('Mulai Sesi Baru'),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Bagian Form Input Tervalidasi
            Text(
              'Form Pemesanan dengan Validasi Berlapis',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // 1. Nama Pemesan
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: '1. Nama Pemesan (3–60 karakter)',
                hintText: 'Contoh: Aisyah Triwulandari',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: PesananValidator.validasiNamaPemesan,
            ),
            const SizedBox(height: 12),

            // 2. Nomor WhatsApp
            TextFormField(
              controller: _waController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: '2. Nomor WhatsApp Pemesan',
                hintText: 'Contoh: 081234567890',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone_android_outlined),
              ),
              validator: PesananValidator.validasiNomorWhatsApp,
            ),
            const SizedBox(height: 12),

            // 3. Email Konfirmasi
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: '3. Email Konfirmasi Struk',
                hintText: 'Contoh: pelanggan@email.com',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: PesananValidator.validasiEmail,
            ),
            const SizedBox(height: 12),

            // 4. Jumlah Porsi
            TextFormField(
              controller: _porsiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: '4. Jumlah Porsi Dimsum Mentai (1–50)',
                hintText: 'Masukkan angka 1 sampai 50',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.ramen_dining_outlined),
              ),
              validator: PesananValidator.validasiJumlahPorsi,
            ),
            const SizedBox(height: 12),

            // 5. Tanggal Pengantaran
            TextFormField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: '5. Tanggal Pengantaran (YYYY-MM-DD)',
                hintText: 'Hari ini s.d. 14 hari ke depan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today_outlined),
              ),
              validator: PesananValidator.validasiTanggalPengantaran,
            ),
            const SizedBox(height: 16),

            // 6. Validasi Format & Ukuran File Lampiran + Least-Privilege Permission
            Text(
              '6. Validasi Berkas Bukti Bayar & Prinsip Least Privilege',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<_OpsiSimulasiLampiran>(
              value: _lampiranDipilih,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'Pilih Skenario Berkas Lampiran',
                border: const OutlineInputBorder(),
                errorText: _errorLampiran,
              ),
              items: _opsiLampiran.map((opsi) {
                return DropdownMenuItem(
                  value: opsi,
                  child: Text(
                    opsi.label,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (pilihan) {
                if (pilihan == null) return;
                setState(() {
                  _lampiranDipilih = pilihan;
                  _errorLampiran = PesananValidator.validasiLampiranFoto(
                    namaFile: pilihan.namaFile,
                    ukuranBytes: pilihan.ukuranBytes,
                  );
                });
              },
            ),
            const SizedBox(height: 12),

            // Uji Permission Kamera Just-In-Time (bukan saat aplikasi pertama dibuka)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status Permission Kamera: ${_labelStatusIzin(_statusIzinKamera)}',
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Permission tidak diminta saat aplikasi dibuka, melainkan hanya ketika tombol kamera ditekan.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _mintaIzinKameraSaatDibutuhkan,
                    icon: const Icon(Icons.camera_alt_outlined, size: 18),
                    label: const Text('Gunakan Kamera (Minta Izin Saat Perlu)'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: _kirimPesananTervalidasi,
              icon: const Icon(Icons.send_outlined),
              label: const Text('Kirim Pesanan Tervalidasi'),
            ),

            if (_ringkasanSubmitBerhasil != null) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: colorScheme.onTertiaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _ringkasanSubmitBerhasil!,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onTertiaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _labelStatusIzin(_StatusIzinKamera status) {
    switch (status) {
      case _StatusIzinKamera.belumDiminta:
        return 'Belum diminta (Prinsip Least Privilege)';
      case _StatusIzinKamera.diizinkan:
        return 'Diizinkan oleh pengguna';
      case _StatusIzinKamera.ditolak:
        return 'Ditolak (Aplikasi tetap berjalan via galeri)';
    }
  }
}