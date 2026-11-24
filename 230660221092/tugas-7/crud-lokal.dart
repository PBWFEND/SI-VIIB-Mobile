import 'package:flutter/material.dart';

void main() {
  runApp(const LabKitCrudApp());
}

// ============================================================================
// 1. MODEL DATA: DataPengajuan
// ============================================================================
class DataPengajuan {
  const DataPengajuan({
    required this.id,
    required this.namaAlat,
    required this.tanggalPinjam,
    required this.durasiJam,
    required this.keperluan,
    required this.status,
  });

  final String id;
  final String namaAlat;
  final String tanggalPinjam;
  final int durasiJam;
  final String keperluan;
  final String status;

  @override
  String toString() =>
      'Pengajuan $namaAlat — $tanggalPinjam ($durasiJam jam) [$status]';
}

class LabKitCrudApp extends StatelessWidget {
  const LabKitCrudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — CRUD Lokal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanDaftarPengajuan(),
    );
  }
}

// ============================================================================
// 2. LAYAR DAFTAR PENGAJUAN (StatefulWidget — Read, Update, Delete)
// ============================================================================
class HalamanDaftarPengajuan extends StatefulWidget {
  const HalamanDaftarPengajuan({super.key});

  @override
  State<HalamanDaftarPengajuan> createState() => _HalamanDaftarPengajuanState();
}

class _HalamanDaftarPengajuanState extends State<HalamanDaftarPengajuan> {
  // State daftar pengajuan peminjaman alat laboratorium (in-memory)
  final List<DataPengajuan> _daftarPengajuan = [
    const DataPengajuan(
      id: '1730001001',
      namaAlat: 'Laptop Dell XPS 13',
      tanggalPinjam: '28 Oktober 2026',
      durasiJam: 2,
      keperluan: 'Praktikum Pemrograman Aplikasi Bergerak',
      status: 'Disetujui',
    ),
    const DataPengajuan(
      id: '1730001002',
      namaAlat: 'Cable Tester RJ45',
      tanggalPinjam: '29 Oktober 2026',
      durasiJam: 3,
      keperluan: 'Praktikum Jaringan Komputer',
      status: 'Menunggu',
    ),
  ];

  // CREATE: Membuka form dan menambahkan data baru ke state
  Future<void> _bukaFormTambah() async {
    final pengajuanBaru = await Navigator.push<DataPengajuan>(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanFormPengajuan(),
      ),
    );

    if (pengajuanBaru != null) {
      setState(() {
        _daftarPengajuan.add(pengajuanBaru);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Pengajuan "${pengajuanBaru.namaAlat}" ditambahkan.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // UPDATE: Mengubah status pengajuan berdasarkan id unik (indexWhere)
  void _ubahStatus(String id, String statusBaru) {
    setState(() {
      final index = _daftarPengajuan.indexWhere((item) => item.id == id);
      if (index != -1) {
        final lama = _daftarPengajuan[index];
        _daftarPengajuan[index] = DataPengajuan(
          id: lama.id,
          namaAlat: lama.namaAlat,
          tanggalPinjam: lama.tanggalPinjam,
          durasiJam: lama.durasiJam,
          keperluan: lama.keperluan,
          status: statusBaru,
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status pengajuan diperbarui menjadi "$statusBaru".'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // DELETE: Konfirmasi AlertDialog sebelum menghapus dengan removeWhere
  Future<void> _konfirmasiHapus(DataPengajuan pengajuan) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Pengajuan?'),
        content: Text(
          'Pengajuan peminjaman "${pengajuan.namaAlat}" pada ${pengajuan.tanggalPinjam} akan dihapus dari daftar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true) {
      setState(() {
        _daftarPengajuan.removeWhere((item) => item.id == pengajuan.id);
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Pengajuan "${pengajuan.namaAlat}" telah dihapus.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Color _warnaStatus(ColorScheme colorScheme, String status) {
    if (status == 'Disetujui') return colorScheme.primaryContainer;
    if (status == 'Ditolak') return colorScheme.errorContainer;
    return colorScheme.secondaryContainer;
  }

  Color _warnaTeksStatus(ColorScheme colorScheme, String status) {
    if (status == 'Disetujui') return colorScheme.onPrimaryContainer;
    if (status == 'Ditolak') return colorScheme.onErrorContainer;
    return colorScheme.onSecondaryContainer;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengajuan Alat Lab'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Riwayat & Status Peminjaman',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Kelola pengajuan, ubah status, atau hapus data',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                Chip(
                  avatar: Icon(
                    Icons.list_alt,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                  label: Text('${_daftarPengajuan.length} Data'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // READ: ListView.builder membaca state _daftarPengajuan
          Expanded(
            child: _daftarPengajuan.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 64,
                          color: colorScheme.outline,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Belum ada pengajuan peminjaman',
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tekan tombol + Ajukan Pinjam untuk menambah data.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12.0),
                    itemCount: _daftarPengajuan.length,
                    itemBuilder: (context, index) {
                      final item = _daftarPengajuan[index];
                      return Card(
                        elevation: 1,
                        margin: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.namaAlat,
                                      style: textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0,
                                      vertical: 4.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _warnaStatus(
                                        colorScheme,
                                        item.status,
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    child: Text(
                                      item.status,
                                      style: textTheme.labelSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: _warnaTeksStatus(
                                          colorScheme,
                                          item.status,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Tanggal: ${item.tanggalPinjam} • Durasi: ${item.durasiJam} jam',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Keperluan: ${item.keperluan}',
                                style: textTheme.bodyMedium,
                              ),
                              const Divider(height: 18),
                              // Tombol aksi Update (Ubah Status) & Delete (Hapus)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton.icon(
                                    onPressed: () =>
                                        _ubahStatus(item.id, 'Disetujui'),
                                    icon: const Icon(
                                      Icons.check_circle_outline,
                                      size: 18,
                                    ),
                                    label: const Text('Setujui'),
                                  ),
                                  TextButton.icon(
                                    onPressed: () =>
                                        _ubahStatus(item.id, 'Ditolak'),
                                    icon: const Icon(
                                      Icons.cancel_outlined,
                                      size: 18,
                                    ),
                                    label: const Text('Tolak'),
                                  ),
                                  IconButton(
                                    tooltip: 'Hapus pengajuan',
                                    onPressed: () => _konfirmasiHapus(item),
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: colorScheme.error,
                                    ),
                                  ),
                                ],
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
        onPressed: _bukaFormTambah,
        icon: const Icon(Icons.add),
        label: const Text('Ajukan Pinjam'),
      ),
    );
  }
}

// ============================================================================
// 3. LAYAR FORM TAMBAH PENGAJUAN (Create Data Baru)
// ============================================================================
class HalamanFormPengajuan extends StatefulWidget {
  const HalamanFormPengajuan({super.key});

  @override
  State<HalamanFormPengajuan> createState() => _HalamanFormPengajuanState();
}

class _HalamanFormPengajuanState extends State<HalamanFormPengajuan> {
  final _formKey = GlobalKey<FormState>();

  final _namaAlatController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _durasiController = TextEditingController();
  final _keperluanController = TextEditingController();

  @override
  void dispose() {
    _namaAlatController.dispose();
    _tanggalController.dispose();
    _durasiController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  void _simpanData() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final pengajuanBaru = DataPengajuan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      namaAlat: _namaAlatController.text.trim(),
      tanggalPinjam: _tanggalController.text.trim(),
      durasiJam: int.parse(_durasiController.text.trim()),
      keperluan: _keperluanController.text.trim(),
      status: 'Menunggu',
    );

    Navigator.pop(context, pengajuanBaru);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pengajuan Pinjam'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            TextFormField(
              controller: _namaAlatController,
              decoration: const InputDecoration(
                labelText: 'Nama Alat Laboratorium',
                hintText: 'Contoh: Proyektor Epson EB-X400',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.devices),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama alat wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Peminjaman',
                hintText: 'Contoh: 30 Oktober 2026',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Tanggal peminjaman wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _durasiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Durasi Peminjaman (Jam)',
                hintText: 'Contoh: 2',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Durasi peminjaman wajib diisi.';
                }
                final angka = int.tryParse(value.trim());
                if (angka == null || angka <= 0) {
                  return 'Durasi harus berupa angka lebih dari 0.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _keperluanController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keperluan Peminjaman',
                hintText: 'Contoh: Simulasi Presentasi Proyek SI',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Keperluan wajib diisi.';
                }
                if (value.trim().length < 5) {
                  return 'Keperluan minimal 5 karakter.';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _simpanData,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Pengajuan'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}