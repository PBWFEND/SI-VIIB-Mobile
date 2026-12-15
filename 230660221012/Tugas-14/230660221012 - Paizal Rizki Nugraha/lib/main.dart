import 'package:flutter/material.dart';

void main() => runApp(const CatatanReleaseApp());

enum DataStatus { idle, loading, success, empty, error }

class Catatan {
  const Catatan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.kategori,
    required this.dibuatPada,
  });

  final int id;
  final String judul;
  final String isi;
  final String kategori;
  final DateTime dibuatPada;

  Catatan copyWith({String? judul, String? isi, String? kategori}) => Catatan(
    id: id,
    judul: judul ?? this.judul,
    isi: isi ?? this.isi,
    kategori: kategori ?? this.kategori,
    dibuatPada: dibuatPada,
  );
}

class CatatanReleaseApp extends StatelessWidget {
  const CatatanReleaseApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'APK Catatan',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4056A1)),
      useMaterial3: true,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: const DaftarCatatanPage(),
  );
}

class DaftarCatatanPage extends StatefulWidget {
  const DaftarCatatanPage({super.key});

  @override
  State<DaftarCatatanPage> createState() => _DaftarCatatanPageState();
}

class _DaftarCatatanPageState extends State<DaftarCatatanPage> {
  final List<Catatan> _items = [];
  final TextEditingController _searchController = TextEditingController();
  DataStatus _status = DataStatus.empty;
  int _nextId = 1;

  List<Catatan> get _filtered {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return _items;
    return _items.where((n) =>
      n.judul.toLowerCase().contains(q) ||
      n.isi.toLowerCase().contains(q) ||
      n.kategori.toLowerCase().contains(q)
    ).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openForm({Catatan? existing}) async {
    final result = await Navigator.of(context).push<Catatan>(
      MaterialPageRoute(builder: (_) => FormCatatanPage(
        existing: existing,
        newId: _nextId,
      )),
    );
    if (result == null || !mounted) return;
    setState(() {
      if (existing == null) {
        _items.add(result);
        _nextId++;
      } else {
        final index = _items.indexWhere((n) => n.id == result.id);
        if (index != -1) _items[index] = result;
      }
      _status = _items.isEmpty ? DataStatus.empty : DataStatus.success;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(existing == null
        ? 'Catatan berhasil ditambahkan'
        : 'Catatan berhasil diperbarui')),
    );
  }

  Future<void> _openDetail(Catatan note) async {
    final action = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => DetailCatatanPage(note: note)),
    );
    if (!mounted || action == null) return;
    if (action == 'edit') {
      final current = _items.where((n) => n.id == note.id).firstOrNull;
      if (current != null) await _openForm(existing: current);
    } else if (action == 'delete') {
      setState(() {
        _items.removeWhere((n) => n.id == note.id);
        _status = _items.isEmpty ? DataStatus.empty : DataStatus.success;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan dihapus')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _filtered;
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width >= 700 ? 32.0 : 16.0;
    return Scaffold(
      appBar: AppBar(
        title: const Text('APK Catatan'),
        actions: [
          IconButton(
            tooltip: 'Tentang aplikasi',
            onPressed: () => showAboutDialog(
              context: context, applicationName: 'APK Catatan',
              applicationVersion: '1.0.0-rc.1',
            ),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Catatan'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: EdgeInsets.fromLTRB(horizontal, 12, horizontal, 88),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Semua Catatan',
                  style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari judul, isi, atau kategori',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      tooltip: 'Hapus pencarian',
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: _status == DataStatus.empty
                    ? const _StateMessage(
                        icon: Icons.note_add_outlined,
                        title: 'Belum ada catatan',
                        message: 'Tekan tombol Catatan untuk membuat catatan pertama.',
                      )
                    : visible.isEmpty
                      ? const _StateMessage(
                          icon: Icons.search_off,
                          title: 'Catatan tidak ditemukan',
                          message: 'Coba kata kunci pencarian yang lain.',
                        )
                      : ListView.separated(
                          itemCount: visible.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final note = visible[index];
                            return Card(
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                                title: Text(note.judul,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                                subtitle: Text(
                                  '${note.kategori} • ${note.isi}',
                                  maxLines: 2, overflow: TextOverflow.ellipsis,
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => _openDetail(note),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FormCatatanPage extends StatefulWidget {
  const FormCatatanPage({super.key, this.existing, required this.newId});
  final Catatan? existing;
  final int newId;

  @override
  State<FormCatatanPage> createState() => _FormCatatanPageState();
}

class _FormCatatanPageState extends State<FormCatatanPage> {
  final _key = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _body;
  late String _category;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.existing?.judul ?? '');
    _body = TextEditingController(text: widget.existing?.isi ?? '');
    _category = widget.existing?.kategori ?? 'Kuliah';
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  String? _validateTitle(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Judul wajib diisi';
    if (v.length < 3) return 'Judul minimal 3 karakter';
    if (v.length > 80) return 'Judul maksimal 80 karakter';
    return null;
  }

  String? _validateBody(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Isi catatan wajib diisi';
    if (v.length < 5) return 'Isi minimal 5 karakter';
    if (v.length > 2000) return 'Isi maksimal 2000 karakter';
    return null;
  }

  void _save() {
    if (!_key.currentState!.validate()) return;
    final old = widget.existing;
    Navigator.of(context).pop(Catatan(
      id: old?.id ?? widget.newId,
      judul: _title.text.trim(),
      isi: _body.text.trim(),
      kategori: _category,
      dibuatPada: old?.dibuatPada ?? DateTime.now(),
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.existing == null
      ? 'Tambah Catatan' : 'Edit Catatan')),
    body: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: ListView(padding: const EdgeInsets.all(20), children: [
        Form(key: _key, child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _title,
              maxLength: 80,
              decoration: const InputDecoration(labelText: 'Judul'),
              validator: _validateTitle,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _body,
              minLines: 4,
              maxLines: 8,
              maxLength: 2000,
              decoration: const InputDecoration(labelText: 'Isi catatan'),
              validator: _validateBody,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: const ['Kuliah', 'Akademik', 'Pribadi', 'Ide']
                .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => _category = v ?? 'Kuliah'),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Simpan'),
            ),
          ],
        )),
      ]),
    )),
  );
}

class DetailCatatanPage extends StatelessWidget {
  const DetailCatatanPage({super.key, required this.note});
  final Catatan note;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detail Catatan')),
    body: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 700),
      child: ListView(padding: const EdgeInsets.all(20), children: [
        Text(note.judul, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Chip(label: Text(note.kategori)),
        const SizedBox(height: 16),
        SelectableText(note.isi),
        const SizedBox(height: 24),
        Wrap(spacing: 12, runSpacing: 8, children: [
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, 'edit'),
            icon: const Icon(Icons.edit_outlined), label: const Text('Edit'),
          ),
          OutlinedButton.icon(
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Hapus catatan?'),
                  content: const Text('Catatan yang dihapus tidak dapat dikembalikan.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context, false),
                      child: const Text('Batal')),
                    FilledButton(onPressed: () => Navigator.pop(context, true),
                      child: const Text('Hapus')),
                  ],
                ),
              );
              if (ok == true && context.mounted) {
                Navigator.pop(context, 'delete');
              }
            },
            icon: const Icon(Icons.delete_outline), label: const Text('Hapus'),
          ),
        ]),
      ]),
    )),
  );
}

class _StateMessage extends StatelessWidget {
  const _StateMessage({required this.icon, required this.title, required this.message});
  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 48, color: Theme.of(context).colorScheme.secondary),
      const SizedBox(height: 12),
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 4),
      Text(message, textAlign: TextAlign.center),
    ],
  ));
}
