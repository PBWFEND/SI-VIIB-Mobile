import 'package:flutter/material.dart';

void main() {
  runApp(const LabKitTestingApp());
}

class LabKitTestingApp extends StatelessWidget {
  const LabKitTestingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — Testing & Bug Fixes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanPengajuanLabKit(),
    );
  }
}

class ItemPengajuanLab {
  const ItemPengajuanLab({
    required this.id,
    required this.namaPemohon,
    required this.email,
    required this.namaAlat,
    required this.durasiJam,
  });

  final String id;
  final String namaPemohon;
  final String email;
  final String namaAlat;
  final int durasiJam;
}

class PengajuanValidator {
  static String? validasiNama(String? value) {
    final nama = value?.trim() ?? '';
    if (nama.isEmpty) {
      return 'Nama pemohon wajib diisi';
    }
    if (nama.length < 3) {
      return 'Nama pemohon minimal 3 karakter';
    }
    return null;
  }

  static String? validasiEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email wajib diisi';
    }
    final polaEmail = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$');
    if (!polaEmail.hasMatch(email)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  static String? validasiAlat(String? value) {
    final alat = value?.trim() ?? '';
    if (alat.isEmpty) {
      return 'Nama alat wajib diisi';
    }
    return null;
  }

  static String? validasiDurasi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Durasi peminjaman wajib diisi';
    }
    final angka = int.tryParse(teks);
    if (angka == null || angka < 1 || angka > 8) {
      return 'Durasi harus antara 1 hingga 8 jam';
    }
    return null;
  }
}

class HalamanPengajuanLabKit extends StatefulWidget {
  const HalamanPengajuanLabKit({
    super.key,
    this.simulasiErrorSimpan = false,
  });

  final bool simulasiErrorSimpan;

  @override
  State<HalamanPengajuanLabKit> createState() => _HalamanPengajuanLabKitState();
}

class _HalamanPengajuanLabKitState extends State<HalamanPengajuanLabKit> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _alatController = TextEditingController();
  final _durasiController = TextEditingController();

  final List<ItemPengajuanLab> _daftarPengajuan = [];
  bool _sedangMenyimpan = false;
  String? _pesanError;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _alatController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  Future<void> _simpanPengajuan() async {
    // Mencegah eksekusi ganda apabila proses penyimpanan sedang berjalan
    if (_sedangMenyimpan) return;

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _sedangMenyimpan = true;
      _pesanError = null;
    });

    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    if (widget.simulasiErrorSimpan) {
      setState(() {
        _sedangMenyimpan = false;
        _pesanError =
            'Gagal menyimpan pengajuan ke server. Silakan periksa koneksi dan coba lagi.';
      });
      return;
    }

    final itemBaru = ItemPengajuanLab(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      namaPemohon: _namaController.text.trim(),
      email: _emailController.text.trim(),
      namaAlat: _alatController.text.trim(),
      durasiJam: int.parse(_durasiController.text.trim()),
    );

    setState(() {
      _daftarPengajuan.insert(0, itemBaru);
      _sedangMenyimpan = false;
      _namaController.clear();
      _emailController.clear();
      _alatController.clear();
      _durasiController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengajuan peminjaman alat berhasil disimpan'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _hapusPengajuan(String id) {
    setState(() {
      _daftarPengajuan.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LabKit Mobile — Pengajuan Alat'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  key: const Key('input_nama'),
                  controller: _namaController,
                  enabled: !_sedangMenyimpan,
                  decoration: const InputDecoration(
                    labelText: 'Nama Pemohon',
                    border: OutlineInputBorder(),
                  ),
                  validator: PengajuanValidator.validasiNama,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('input_email'),
                  controller: _emailController,
                  enabled: !_sedangMenyimpan,
                  decoration: const InputDecoration(
                    labelText: 'Email Mahasiswa',
                    border: OutlineInputBorder(),
                  ),
                  validator: PengajuanValidator.validasiEmail,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('input_alat'),
                  controller: _alatController,
                  enabled: !_sedangMenyimpan,
                  decoration: const InputDecoration(
                    labelText: 'Nama Alat Laboratorium',
                    border: OutlineInputBorder(),
                  ),
                  validator: PengajuanValidator.validasiAlat,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('input_durasi'),
                  controller: _durasiController,
                  enabled: !_sedangMenyimpan,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Durasi Peminjaman (Jam)',
                    border: OutlineInputBorder(),
                  ),
                  validator: PengajuanValidator.validasiDurasi,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  key: const Key('tombol_simpan'),
                  onPressed: _sedangMenyimpan ? null : _simpanPengajuan,
                  child: Text(
                    _sedangMenyimpan ? 'Menyimpan...' : 'Simpan Pengajuan',
                  ),
                ),
              ],
            ),
          ),
          if (_pesanError != null) ...[
            const SizedBox(height: 16),
            Card(
              color: colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  _pesanError!,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 20),
          Text(
            'Daftar Pengajuan (${_daftarPengajuan.length})',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (_daftarPengajuan.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24.0),
              child: Center(
                child: Text('Belum ada pengajuan peminjaman alat.'),
              ),
            )
          else
            ..._daftarPengajuan.map(
              (item) => Card(
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  title: Text('${item.namaAlat} (${item.durasiJam} jam)'),
                  subtitle: Text('${item.namaPemohon} • ${item.email}'),
                  trailing: IconButton(
                    key: Key('hapus_${item.id}'),
                    tooltip: 'Hapus pengajuan',
                    onPressed: () => _hapusPengajuan(item.id),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}