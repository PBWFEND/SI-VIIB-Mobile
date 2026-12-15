import 'package:flutter/material.dart';

void main() {
  runApp(const AplikasiCatatan());
}

// MODEL DATA
class Catatan {
  final String id;
  final String judul;
  final String isi;
  final String kategori;
  final String status;

  const Catatan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.kategori,
    required this.status,
  });

  @override
  String toString() {
    return 'Catatan(id: $id, judul: $judul, '
        'isi: $isi, kategori: $kategori, status: $status)';
  }
}

// APLIKASI UTAMA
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
      home: const BerandaCatatan(),
    );
  }
}

// HALAMAN DAFTAR CATATAN
class BerandaCatatan extends StatefulWidget {
  const BerandaCatatan({super.key});

  @override
  State<BerandaCatatan> createState() => _BerandaCatatanState();
}

class _BerandaCatatanState extends State<BerandaCatatan> {
  // Data catatan disimpan di State.
  final List<Catatan> daftarCatatan = [
    const Catatan(
      id: 'CAT-001',
      judul: 'Tugas Pemrograman',
      isi: 'Menyelesaikan tugas pemrograman Flutter.',
      kategori: 'Kuliah',
      status: 'Belum selesai',
    ),
    const Catatan(
      id: 'CAT-002',
      judul: 'Jadwal Bimbingan',
      isi: 'Melakukan bimbingan dengan dosen pembimbing.',
      kategori: 'Akademik',
      status: 'Selesai',
    ),
    const Catatan(
      id: 'CAT-003',
      judul: 'Ide Proyek Aplikasi',
      isi: 'Mengembangkan ide untuk proyek aplikasi.',
      kategori: 'Ide',
      status: 'Belum selesai',
    ),
  ];

  final TextEditingController _pencarianController = TextEditingController();

  String kataKunci = '';

  // DATA YANG DITAMPILKAN
  List<Catatan> get catatanTersaring {
    return daftarCatatan.where((catatan) {
      return catatan.judul.toLowerCase().contains(kataKunci.toLowerCase());
    }).toList();
  }

  // CREATE DAN UPDATE MELALUI FORM
  Future<void> _bukaForm({Catatan? catatan}) async {
    final judulController = TextEditingController(text: catatan?.judul ?? '');
    final isiController = TextEditingController(text: catatan?.isi ?? '');

    String kategori = catatan?.kategori ?? 'Kuliah';
    String status = catatan?.status ?? 'Belum selesai';

    final formKey = GlobalKey<FormState>();

    final hasil = await showDialog<Catatan>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(catatan == null ? 'Tambah Catatan' : 'Edit Catatan'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: judulController,
                        decoration: const InputDecoration(
                          labelText: 'Judul Catatan',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Judul wajib diisi.';
                          }
                          if (value.trim().length < 3) {
                            return 'Judul minimal 3 karakter.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: isiController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Isi Catatan',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Isi catatan wajib diisi.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: kategori,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Kuliah',
                            child: Text('Kuliah'),
                          ),
                          DropdownMenuItem(
                            value: 'Akademik',
                            child: Text('Akademik'),
                          ),
                          DropdownMenuItem(value: 'Ide', child: Text('Ide')),
                          DropdownMenuItem(
                            value: 'Pribadi',
                            child: Text('Pribadi'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              kategori = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: status,
                        decoration: const InputDecoration(
                          labelText: 'Status',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Belum selesai',
                            child: Text('Belum selesai'),
                          ),
                          DropdownMenuItem(
                            value: 'Selesai',
                            child: Text('Selesai'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              status = value;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Batal'),
                ),
                FilledButton(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    // ID lama dipertahankan saat edit.
                    // ID baru dibuat otomatis saat tambah.
                    final id =
                        catatan?.id ??
                        'CAT-${DateTime.now().microsecondsSinceEpoch}';

                    final dataBaru = Catatan(
                      id: id,
                      judul: judulController.text.trim(),
                      isi: isiController.text.trim(),
                      kategori: kategori,
                      status: status,
                    );

                    Navigator.pop(dialogContext, dataBaru);
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );

    judulController.dispose();
    isiController.dispose();

    if (!mounted || hasil == null) return;

    if (catatan == null) {
      // CREATE
      setState(() {
        daftarCatatan.add(hasil);
      });

      _tampilkanPesan('Catatan berhasil ditambahkan.');
    } else {
      // UPDATE menggunakan indexWhere berdasarkan ID.
      final index = daftarCatatan.indexWhere((item) => item.id == hasil.id);

      if (index != -1) {
        setState(() {
          daftarCatatan[index] = hasil;
        });

        _tampilkanPesan('Catatan berhasil diperbarui.');
      }
    }
  }

  // DELETE DENGAN KONFIRMASI
  Future<void> _hapusCatatan(Catatan catatan) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Catatan?'),
          content: Text(
            'Apakah Anda yakin ingin menghapus '
            '"${catatan.judul}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (!mounted || konfirmasi != true) return;

    // DELETE menggunakan removeWhere berdasarkan ID.
    setState(() {
      daftarCatatan.removeWhere((item) => item.id == catatan.id);
    });

    _tampilkanPesan('Catatan berhasil dihapus.');
  }

  // READ DETAIL
  void _lihatDetail(Catatan catatan) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(catatan.judul),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ID: ${catatan.id}'),
              const SizedBox(height: 8),
              Text('Kategori: ${catatan.kategori}'),
              Text('Status: ${catatan.status}'),
              const Divider(height: 24),
              Text(catatan.isi),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context);
                _bukaForm(catatan: catatan);
              },
              icon: const Icon(Icons.edit),
              label: const Text('Edit'),
            ),
          ],
        );
      },
    );
  }

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  void dispose() {
    _pencarianController.dispose();
    super.dispose();
  }

  // TAMPILAN BERANDA
  @override
  Widget build(BuildContext context) {
    final dataTampil = catatanTersaring;

    return Scaffold(
      appBar: AppBar(
        title: const Text('APK Catatan'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _pencarianController,
              decoration: InputDecoration(
                hintText: 'Cari judul catatan...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _pencarianController.clear();
                    setState(() {
                      kataKunci = '';
                    });
                  },
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  kataKunci = value;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Daftar Catatan (${dataTampil.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Text(
                  'Total: ${daftarCatatan.length}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: dataTampil.isEmpty
                ? const Center(child: Text('Catatan tidak ditemukan.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: dataTampil.length,
                    itemBuilder: (context, index) {
                      final catatan = dataTampil[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(
                              catatan.status == 'Selesai'
                                  ? Icons.check
                                  : Icons.note_alt_outlined,
                            ),
                          ),
                          title: Text(
                            catatan.judul,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${catatan.kategori} • ${catatan.status}',
                          ),
                          onTap: () => _lihatDetail(catatan),
                          trailing: PopupMenuButton<String>(
                            onSelected: (pilihan) {
                              if (pilihan == 'edit') {
                                _bukaForm(catatan: catatan);
                              } else if (pilihan == 'hapus') {
                                _hapusCatatan(catatan);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(value: 'edit', child: Text('Edit')),
                              PopupMenuItem(
                                value: 'hapus',
                                child: Text('Hapus'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _bukaForm(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Catatan'),
      ),
    );
  }
}
