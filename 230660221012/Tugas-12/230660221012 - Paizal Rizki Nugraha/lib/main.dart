import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(const ApkCatatan());

class ApkCatatan extends StatelessWidget {
  const ApkCatatan({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'APK Catatan', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)), useMaterial3: true),
    home: const FormCatatanPage(),
  );
}

class FormCatatanPage extends StatefulWidget {
  const FormCatatanPage({super.key});
  @override
  State<FormCatatanPage> createState() => _FormCatatanPageState();
}

class _FormCatatanPageState extends State<FormCatatanPage> {
  final _key = GlobalKey<FormState>();
  final _judul = TextEditingController();
  final _isi = TextEditingController();
  final _email = TextEditingController();
  final _picker = ImagePicker();
  String? _kategori;
  XFile? _lampiran;
  bool _proses = false;
  static const _kategoriValid = ['Kuliah', 'Akademik', 'Pribadi', 'Ide'];

  // Validator 1: judul wajib, panjang 3-80 karakter.
  String? _validasiJudul(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Judul wajib diisi.';
    if (s.length < 3) return 'Judul minimal 3 karakter.';
    if (s.length > 80) return 'Judul maksimal 80 karakter.';
    return null;
  }

  // Validator 2: isi wajib, panjang 5-2000 karakter.
  String? _validasiIsi(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Isi catatan wajib diisi.';
    if (s.length < 5) return 'Isi catatan minimal 5 karakter.';
    if (s.length > 2000) return 'Isi catatan maksimal 2000 karakter.';
    return null;
  }

  // Validator 3: email opsional, tetapi format diperiksa jika diisi.
  String? _validasiEmail(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return null;
    if (!RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$').hasMatch(s)) {
      return 'Format email tidak valid.';
    }
    return null;
  }

  // Validator 4: kategori harus berasal dari daftar yang diizinkan.
  String? _validasiKategori(String? v) =>
      v == null || !_kategoriValid.contains(v) ? 'Pilih salah satu kategori.' : null;

  // Validator 5: file opsional, hanya JPG/JPEG/PNG maksimal 5 MB.
  Future<String?> _validasiFile(XFile? f) async {
    if (f == null) return null;
    final ext = f.name.split('.').last.toLowerCase();
    if (!['jpg', 'jpeg', 'png'].contains(ext)) return 'Format file harus JPG, JPEG, atau PNG.';
    if (await f.length() > 5 * 1024 * 1024) return 'Ukuran file maksimal 5 MB.';
    return null;
  }

  Future<void> _pilihFile() async {
    try {
      final f = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80, maxWidth: 1600);
      if (!mounted || f == null) return;
      final err = await _validasiFile(f);
      if (!mounted) return;
      if (err != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      } else {
        setState(() => _lampiran = f);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lampiran tidak dapat diakses. Periksa izin perangkat.')),
      );
    }
  }

  Future<void> _simpan() async {
    if (!_key.currentState!.validate()) return;
    final err = await _validasiFile(_lampiran);
    if (!mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      return;
    }
    setState(() => _proses = true);
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    setState(() => _proses = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Validasi berhasil. Catatan siap diproses.')),
    );
  }

  @override
  void dispose() {
    _judul.dispose(); _isi.dispose(); _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('APK Catatan - Validasi Input'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary),
    body: Form(key: _key, child: ListView(padding: const EdgeInsets.all(16), children: [
      Text('Tambah Catatan', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 16),
      TextFormField(controller: _judul, maxLength: 80,
        decoration: const InputDecoration(labelText: 'Judul *', border: OutlineInputBorder()),
        validator: _validasiJudul),
      const SizedBox(height: 12),
      TextFormField(controller: _isi, maxLines: 4, maxLength: 2000,
        decoration: const InputDecoration(labelText: 'Isi catatan *', border: OutlineInputBorder()),
        validator: _validasiIsi),
      const SizedBox(height: 12),
      TextFormField(controller: _email, keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(labelText: 'Email kontak (opsional)', border: OutlineInputBorder()),
        validator: _validasiEmail),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        value: _kategori, decoration: const InputDecoration(labelText: 'Kategori *', border: OutlineInputBorder()),
        items: _kategoriValid.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: (v) => setState(() => _kategori = v), validator: _validasiKategori),
      const SizedBox(height: 12),
      OutlinedButton.icon(onPressed: _pilihFile, icon: const Icon(Icons.attach_file),
        label: Text(_lampiran?.name ?? 'Pilih lampiran foto (opsional)')),
      const Text('JPG/JPEG/PNG, maksimal 5 MB.'),
      const SizedBox(height: 20),
      FilledButton.icon(onPressed: _proses ? null : _simpan,
        icon: const Icon(Icons.verified), label: Text(_proses ? 'Memproses...' : 'Validasi dan Simpan')),
      const SizedBox(height: 12),
      const Text('Validasi ini berjalan di client. Backend harus memvalidasi ulang seluruh input.',
        style: TextStyle(fontStyle: FontStyle.italic)),
    ])),
  );
}
