import 'package:flutter/material.dart';

void main() {
  runApp(const AplikasiCatatan());
}

// Model data catatan
class Catatan {
  final String judul;
  final String isi;
  final String kategori;
  final String status;

  const Catatan({
    required this.judul,
    required this.isi,
    required this.kategori,
    required this.status,
  });
}

class AplikasiCatatan extends StatelessWidget {
  const AplikasiCatatan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APK Catatan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const BerandaScreen(),
        '/detail': (context) {
          final arguments = ModalRoute.of(context)?.settings.arguments;
          return DetailScreen(arguments: arguments);
        },
        '/form': (context) {
          final arguments = ModalRoute.of(context)?.settings.arguments;
          return FormCatatanScreen(arguments: arguments);
        },
      },
    );
  }
}

// Layar utama / daftar catatan
class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  final List<Catatan> daftarCatatan = [
    const Catatan(
      judul: 'Tugas Pemrograman',
      isi: 'Menyelesaikan tugas pemrograman Flutter.',
      kategori: 'Kuliah',
      status: 'Belum selesai',
    ),
    const Catatan(
      judul: 'Jadwal Bimbingan',
      isi: 'Melakukan bimbingan dengan dosen pembimbing.',
      kategori: 'Akademik',
      status: 'Selesai',
    ),
    const Catatan(
      judul: 'Ide Proyek Aplikasi',
      isi: 'Mengembangkan ide untuk proyek aplikasi.',
      kategori: 'Ide',
      status: 'Belum selesai',
    ),
    const Catatan(
      judul: 'Belanja Mingguan',
      isi: 'Membeli kebutuhan sehari-hari.',
      kategori: 'Pribadi',
      status: 'Selesai',
    ),
  ];

  Future<void> tambahCatatan() async {
    final hasil = await Navigator.pushNamed(context, '/form');

    if (!mounted) return;

    if (hasil is Catatan) {
      setState(() {
        daftarCatatan.add(hasil);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan berhasil ditambahkan.')),
      );
    }
  }

  Future<void> bukaDetail(Catatan catatan) async {
    final hasil = await Navigator.pushNamed(
      context,
      '/detail',
      arguments: catatan,
    );

    if (!mounted) return;

    if (hasil is Catatan) {
      setState(() {
        final index = daftarCatatan.indexOf(catatan);
        if (index != -1) {
          daftarCatatan[index] = hasil;
        }
      });
    }
  }

  void hapusCatatan(int index) {
    setState(() {
      daftarCatatan.removeAt(index);
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Catatan berhasil dihapus.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('APK Catatan'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: daftarCatatan.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.note_alt_outlined, size: 64),
                  SizedBox(height: 12),
                  Text('Belum ada catatan.'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarCatatan.length,
              itemBuilder: (context, index) {
                final catatan = daftarCatatan[index];

                return Card(
                  child: ListTile(
                    title: Text(
                      catatan.judul,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${catatan.kategori} • ${catatan.status}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => hapusCatatan(index),
                    ),
                    onTap: () => bukaDetail(catatan),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: tambahCatatan,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Catatan'),
      ),
    );
  }
}

// Layar detail catatan
class DetailScreen extends StatelessWidget {
  final Object? arguments;

  const DetailScreen({super.key, required this.arguments});

  @override
  Widget build(BuildContext context) {
    // Pemeriksaan tipe dan kondisi null
    if (arguments is! Catatan) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Catatan')),
        body: const Center(child: Text('Data catatan tidak ditemukan.')),
      );
    }

    final catatan = arguments as Catatan;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Catatan')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              catatan.judul,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text('Kategori: ${catatan.kategori}'),
            const SizedBox(height: 8),
            Text('Status: ${catatan.status}'),
            const Divider(height: 28),
            const Text(
              'Isi Catatan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(catatan.isi),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.edit),
                label: const Text('Edit Catatan'),
                onPressed: () async {
                  final hasil = await Navigator.pushNamed(
                    context,
                    '/form',
                    arguments: catatan,
                  );

                  if (context.mounted && hasil is Catatan) {
                    Navigator.pop(context, hasil);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Form tambah dan edit catatan
class FormCatatanScreen extends StatefulWidget {
  final Object? arguments;

  const FormCatatanScreen({super.key, required this.arguments});

  @override
  State<FormCatatanScreen> createState() => _FormCatatanScreenState();
}

class _FormCatatanScreenState extends State<FormCatatanScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _judulController = TextEditingController();

  final TextEditingController _isiController = TextEditingController();

  String? _kategori;
  String? _status;

  bool get sedangEdit => widget.arguments is Catatan;

  @override
  void initState() {
    super.initState();

    // Jika arguments berisi Catatan, form digunakan untuk edit.
    if (widget.arguments is Catatan) {
      final catatan = widget.arguments as Catatan;

      _judulController.text = catatan.judul;
      _isiController.text = catatan.isi;
      _kategori = catatan.kategori;
      _status = catatan.status;
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _isiController.dispose();
    super.dispose();
  }

  void simpanCatatan() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final hasil = Catatan(
      judul: _judulController.text.trim(),
      isi: _isiController.text.trim(),
      kategori: _kategori!,
      status: _status!,
    );

    Navigator.pop(context, hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(sedangEdit ? 'Edit Catatan' : 'Tambah Catatan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Catatan',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul catatan wajib diisi.';
                  }
                  if (value.trim().length < 3) {
                    return 'Judul minimal 3 karakter.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _isiController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Isi Catatan',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Isi catatan wajib diisi.';
                  }
                  if (value.trim().length < 5) {
                    return 'Isi minimal 5 karakter.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Kuliah', child: Text('Kuliah')),
                  DropdownMenuItem(value: 'Akademik', child: Text('Akademik')),
                  DropdownMenuItem(value: 'Ide', child: Text('Ide')),
                  DropdownMenuItem(value: 'Pribadi', child: Text('Pribadi')),
                ],
                onChanged: (value) {
                  setState(() {
                    _kategori = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Silakan pilih kategori.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Belum selesai',
                    child: Text('Belum selesai'),
                  ),
                  DropdownMenuItem(value: 'Selesai', child: Text('Selesai')),
                ],
                onChanged: (value) {
                  setState(() {
                    _status = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Silakan pilih status.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              FilledButton.icon(
                onPressed: simpanCatatan,
                icon: const Icon(Icons.save),
                label: Text(sedangEdit ? 'Simpan Perubahan' : 'Simpan Catatan'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
