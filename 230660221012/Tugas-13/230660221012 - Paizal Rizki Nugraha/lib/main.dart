import 'package:flutter/material.dart';

void main() => runApp(const CatatanApp());

class Catatan {
  const Catatan({required this.judul, required this.isi, required this.kategori, this.email});
  final String judul;
  final String isi;
  final String kategori;
  final String? email;
}

class CatatanApp extends StatelessWidget {
  const CatatanApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'APK Catatan',
    theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
    home: CatatanPage(),
  );
}

class CatatanPage extends StatefulWidget {
  const CatatanPage({super.key});
  @override
  State<CatatanPage> createState() => _CatatanPageState();
}

class _CatatanPageState extends State<CatatanPage> {
  final List<Catatan> _catatan = [];

  Future<void> _simpan(Catatan note) async {
    if (note.judul.toUpperCase() == 'GAGAL SIMPAN') {
      throw Exception('Simulasi kegagalan penyimpanan');
    }
    setState(() => _catatan.add(note));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('APK Catatan')),
    body: Column(children: [
      Expanded(child: _catatan.isEmpty
        ? const Center(key: Key('empty-state'), child: Text('Belum ada catatan'))
        : ListView.builder(
            key: const Key('note-list'),
            itemCount: _catatan.length,
            itemBuilder: (context, i) => ListTile(
              title: Text(_catatan[i].judul),
              subtitle: Text('${_catatan[i].kategori} • ${_catatan[i].isi}'),
              trailing: IconButton(
                tooltip: 'Hapus ${_catatan[i].judul}',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => setState(() => _catatan.removeAt(i)),
              ),
            ),
          )),
      Padding(padding: const EdgeInsets.all(16), child: SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          key: const Key('add-note-button'),
          onPressed: () => showModalBottomSheet<void>(
            context: context, isScrollControlled: true,
            builder: (_) => Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: NoteForm(onSave: _simpan),
            ),
          ),
          icon: const Icon(Icons.add), label: const Text('Tambah Catatan'),
        ),
      )),
    ]),
  );
}

class NoteForm extends StatefulWidget {
  const NoteForm({super.key, required this.onSave});
  final Future<void> Function(Catatan) onSave;
  @override
  State<NoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends State<NoteForm> {
  final _formKey = GlobalKey<FormState>();
  final _judul = TextEditingController();
  final _isi = TextEditingController();
  final _email = TextEditingController();
  String? _kategori = 'Kuliah';
  bool _busy = false;

  @override
  void dispose() {
    _judul.dispose(); _isi.dispose(); _email.dispose();
    super.dispose();
  }

  String? _validasiJudul(String? value) {
    // Bug fix: pangkas spasi sebelum pemeriksaan kosong dan panjang.
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Judul wajib diisi';
    if (v.length < 3) return 'Judul minimal 3 karakter';
    if (v.length > 80) return 'Judul maksimal 80 karakter';
    return null;
  }

  String? _validasiIsi(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Isi catatan wajib diisi';
    if (v.length < 5) return 'Isi minimal 5 karakter';
    if (v.length > 2000) return 'Isi maksimal 2000 karakter';
    return null;
  }

  String? _validasiEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)
      ? null : 'Format email tidak valid';
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    final note = Catatan(
      judul: _judul.text.trim(), isi: _isi.text.trim(),
      kategori: _kategori!, email: _email.text.trim().isEmpty ? null : _email.text.trim(),
    );
    try {
      await widget.onSave(note);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan berhasil disimpan')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyimpan catatan')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Form(key: _formKey, child: Column(
      mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Tambah Catatan', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        TextFormField(key: const Key('title-field'), controller: _judul,
          decoration: const InputDecoration(labelText: 'Judul'), validator: _validasiJudul),
        TextFormField(key: const Key('body-field'), controller: _isi,
          decoration: const InputDecoration(labelText: 'Isi catatan'),
          minLines: 2, maxLines: 4, validator: _validasiIsi),
        TextFormField(key: const Key('email-field'), controller: _email,
          decoration: const InputDecoration(labelText: 'Email (opsional)'),
          keyboardType: TextInputType.emailAddress, validator: _validasiEmail),
        DropdownButtonFormField<String>(
          key: const Key('category-field'), value: _kategori,
          decoration: const InputDecoration(labelText: 'Kategori'),
          items: const ['Kuliah', 'Akademik', 'Pribadi', 'Ide']
            .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
          onChanged: (v) => setState(() => _kategori = v),
          validator: (v) => v == null ? 'Kategori wajib dipilih' : null,
        ),
        const SizedBox(height: 16),
        FilledButton(key: const Key('save-button'), onPressed: _busy ? null : _submit,
          child: Text(_busy ? 'Menyimpan...' : 'Simpan')),
      ],
    )),
  );
}
