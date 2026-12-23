import 'package:flutter/material.dart';

void main() {
  runApp(const LabKitValidasiApp());
}

class LabKitValidasiApp extends StatelessWidget {
  const LabKitValidasiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — Validasi & Keamanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanFormValidasiAman(),
    );
  }
}

class HalamanFormValidasiAman extends StatefulWidget {
  const HalamanFormValidasiAman({super.key});

  @override
  State<HalamanFormValidasiAman> createState() =>
      _HalamanFormValidasiAmanState();
}

class _HalamanFormValidasiAmanState extends State<HalamanFormValidasiAman> {
  final _formKey = GlobalKey<FormState>();

  final _namaPemohonController = TextEditingController();
  final _emailController = TextEditingController();
  final _namaAlatController = TextEditingController();
  final _durasiController = TextEditingController();
  final _keperluanController = TextEditingController();

  bool _sedangMengirim = false;

  @override
  void dispose() {
    _namaPemohonController.dispose();
    _emailController.dispose();
    _namaAlatController.dispose();
    _durasiController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  /// Validator 1: Nama pemohon (wajib + batas panjang 3–60 karakter)
  String? _validasiNama(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama pemohon wajib diisi.';
    }
    if (teks.length < 3 || teks.length > 60) {
      return 'Nama pemohon harus 3–60 karakter.';
    }
    return null;
  }

  /// Validator 2: Email (wajib + format dasar email)
  String? _validasiEmail(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Email wajib diisi.';
    }
    final polaEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!polaEmail.hasMatch(teks)) {
      return 'Masukkan format email yang valid (contoh: raka@kampus.ac.id).';
    }
    return null;
  }

  /// Validator 3: Nama alat (wajib + maks 80 karakter)
  String? _validasiNamaAlat(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama alat wajib diisi.';
    }
    if (teks.length > 80) {
      return 'Nama alat maksimal 80 karakter.';
    }
    return null;
  }

  /// Validator 4: Durasi jam (wajib + angka bulat 1–24)
  String? _validasiDurasi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Durasi peminjaman wajib diisi.';
    }
    final angka = int.tryParse(teks);
    if (angka == null || angka < 1 || angka > 24) {
      return 'Durasi harus berupa angka antara 1 sampai 24 jam.';
    }
    return null;
  }

  /// Validator 5: Keperluan (wajib + 5–200 karakter)
  String? _validasiKeperluan(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Keperluan wajib diisi.';
    }
    if (teks.length < 5 || teks.length > 200) {
      return 'Keperluan minimal 5 karakter dan maksimal 200 karakter.';
    }
    return null;
  }

  Future<void> _kirimPengajuan() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _sedangMengirim = true;
    });

    // Simulasi pengiriman melalui HTTPS tanpa mencetak data sensitif ke log.
    await Future<void>.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;

    setState(() {
      _sedangMengirim = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Validasi lulus. Pengajuan "${_namaAlatController.text.trim()}" '
          'siap dikirim ke server melalui HTTPS.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pengajuan Aman — LabKit'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.verified_user_outlined,
                      color: colorScheme.onPrimaryContainer),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Seluruh input divalidasi di perangkat sebelum '
                      'dikirim melalui koneksi HTTPS.',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            TextFormField(
              controller: _namaPemohonController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Nama Pemohon',
                hintText: 'Contoh: Raka Pratama',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: _validasiNama,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emailController,
              enabled: !_sedangMengirim,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Kampus',
                hintText: 'Contoh: raka@kampus.ac.id',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: _validasiEmail,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _namaAlatController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Nama Alat Laboratorium',
                hintText: 'Contoh: Laptop Dell XPS 13',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.devices),
              ),
              validator: _validasiNamaAlat,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _durasiController,
              enabled: !_sedangMengirim,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Durasi Pinjam (Jam)',
                hintText: 'Rentang 1–24 jam',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer_outlined),
              ),
              validator: _validasiDurasi,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _keperluanController,
              enabled: !_sedangMengirim,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keperluan Peminjaman',
                hintText: 'Contoh: Praktikum Pemrograman Aplikasi Bergerak',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description_outlined),
              ),
              validator: _validasiKeperluan,
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _sedangMengirim ? null : _kirimPengajuan,
              icon: _sedangMengirim
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.lock_outline),
              label: Text(
                _sedangMengirim ? 'Memvalidasi...' : 'Validasi & Kirim',
              ),
            ),
          ],
        ),
      ),
    );
  }
}