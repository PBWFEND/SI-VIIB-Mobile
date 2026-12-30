import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'models/pengajuan_alat.dart';
import 'services/lampiran_foto_service.dart';
import 'services/pengajuan_repository.dart';
import 'validators/pengajuan_validator.dart';

void main() {
  runApp(LabKitApp());
}

class LabKitApp extends StatelessWidget {
  LabKitApp({super.key, PengajuanRepository? repository})
      : repository = repository ?? PengajuanRepository();

  final PengajuanRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: HalamanDaftarPengajuan(repository: repository),
    );
  }
}

class HalamanDaftarPengajuan extends StatefulWidget {
  const HalamanDaftarPengajuan({super.key, required this.repository});

  final PengajuanRepository repository;

  @override
  State<HalamanDaftarPengajuan> createState() => _HalamanDaftarPengajuanState();
}

class _HalamanDaftarPengajuanState extends State<HalamanDaftarPengajuan> {
  final LampiranFotoService _fotoService = LampiranFotoService();
  List<PengajuanAlat> _semuaPengajuan = [];
  StatusPengajuan? _filterStatus;
  String? _selectedId;
  bool _sedangMemuat = true;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  Future<void> _muatData() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });
    try {
      final data = await widget.repository.ambilSemua();
      if (!mounted) return;
      setState(() {
        _semuaPengajuan = data;
        if (_selectedId == null && data.isNotEmpty) {
          _selectedId = data.first.id;
        }
        _sedangMemuat = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _pesanError = 'Gagal memuat data pengajuan. Periksa lalu coba lagi.';
        _sedangMemuat = false;
      });
    }
  }

  List<PengajuanAlat> get _dataTersaring {
    if (_filterStatus == null) return _semuaPengajuan;
    return _semuaPengajuan.where((p) => p.status == _filterStatus).toList();
  }

  PengajuanAlat? get _itemTerpilih {
    final daftar = _dataTersaring;
    if (daftar.isEmpty) return null;
    final found = daftar.where((p) => p.id == _selectedId);
    return found.isNotEmpty ? found.first : daftar.first;
  }

  Future<void> _bukaFormTambah() async {
    final hasil = await Navigator.of(context).push<PengajuanAlat>(
      MaterialPageRoute(
        builder: (_) => HalamanFormPengajuan(repository: widget.repository),
      ),
    );
    if (hasil != null && mounted) {
      await _muatData();
      setState(() => _selectedId = hasil.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pengajuan ${hasil.id} berhasil ditambahkan.')),
      );
    }
  }

  Future<void> _ubahStatus(String id, StatusPengajuan statusBaru) async {
    try {
      await widget.repository.ubahStatus(id, statusBaru);
      await _muatData();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Status diubah menjadi ${statusBaru.label}.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memperbarui status pengajuan.')),
      );
    }
  }

  Future<void> _hapusPengajuan(String id) async {
    await widget.repository.hapus(id);
    if (_selectedId == id) _selectedId = null;
    await _muatData();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengajuan berhasil dihapus.')),
    );
  }

  Future<void> _lampirkanFoto(String id, ImageSource sumber) async {
    final hasil = await _fotoService.pilihFoto(sumber);
    if (!mounted) return;
    if (hasil.dibatalkan) return;
    if (hasil.pesanError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(hasil.pesanError!)),
      );
      return;
    }
    await widget.repository.simpanLampiran(
      id: id,
      bytes: hasil.bytes!,
      namaFile: hasil.namaFile ?? 'lampiran.jpg',
    );
    await _muatData();
  }

  @override
  Widget build(BuildContext context) {
    final daftar = _dataTersaring;

    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Pengajuan (${_semuaPengajuan.length})'),
        actions: [
          IconButton(
            onPressed: _muatData,
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang data',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('tombol_tambah'),
        onPressed: _bukaFormTambah,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: _sedangMemuat
          ? const Center(child: CircularProgressIndicator())
          : _pesanError != null
              ? _buildStateGagal()
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final duaKolom = constraints.maxWidth >= 720;
                    final panelFilter = _buildFilterBar();
                    final isiDaftar = daftar.isEmpty
                        ? _buildStateKosong()
                        : _buildListPengajuan(daftar, duaKolom);

                    if (!duaKolom) {
                      return Column(
                        children: [
                          panelFilter,
                          Expanded(child: isiDaftar),
                        ],
                      );
                    }

                    final terpilih = _itemTerpilih;
                    return Column(
                      children: [
                        panelFilter,
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 340, child: isiDaftar),
                              const VerticalDivider(width: 1),
                              Expanded(
                                child: terpilih == null
                                    ? const Center(
                                        child: Text('Pilih pengajuan untuk melihat detail.'),
                                      )
                                    : SingleChildScrollView(
                                        padding: const EdgeInsets.all(24),
                                        child: DetailPengajuanContent(
                                          item: terpilih,
                                          onUbahStatus: (s) => _ubahStatus(terpilih.id, s),
                                          onLampirkanFoto: (src) =>
                                              _lampirkanFoto(terpilih.id, src),
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
    );
  }

  Widget _buildFilterBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          FilterChip(
            label: const Text('Semua'),
            selected: _filterStatus == null,
            onSelected: (_) => setState(() => _filterStatus = null),
          ),
          const SizedBox(width: 8),
          ...StatusPengajuan.values.map((status) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(status.label),
                selected: _filterStatus == status,
                onSelected: (_) => setState(() => _filterStatus = status),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildListPengajuan(List<PengajuanAlat> daftar, bool duaKolom) {
    final scheme = Theme.of(context).colorScheme;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: daftar.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = daftar[index];
        final isSelected = duaKolom && item.id == _selectedId;
        return Card(
          color: isSelected ? scheme.primaryContainer : null,
          child: ListTile(
            title: Text(
              item.namaAlat,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('${item.namaPemohon} • ${item.status.label}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Hapus pengajuan',
              onPressed: () => _hapusPengajuan(item.id),
            ),
            onTap: () {
              if (duaKolom) {
                setState(() => _selectedId = item.id);
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => HalamanDetailPengajuan(
                      item: item,
                      onUbahStatus: (s) async {
                        await _ubahStatus(item.id, s);
                      },
                      onLampirkanFoto: (src) async {
                        await _lampirkanFoto(item.id, src);
                      },
                    ),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }

  Widget _buildStateKosong() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 48),
            const SizedBox(height: 12),
            const Text(
              'Belum ada pengajuan peminjaman alat.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            if (_filterStatus != null)
              OutlinedButton(
                onPressed: () => setState(() => _filterStatus = null),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(160, 48),
                ),
                child: const Text('Reset Filter'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStateGagal() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(_pesanError!, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _muatData,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(160, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HalamanDetailPengajuan extends StatelessWidget {
  const HalamanDetailPengajuan({
    super.key,
    required this.item,
    required this.onUbahStatus,
    required this.onLampirkanFoto,
  });

  final PengajuanAlat item;
  final Future<void> Function(StatusPengajuan) onUbahStatus;
  final Future<void> Function(ImageSource) onLampirkanFoto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail ${item.id}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: DetailPengajuanContent(
          item: item,
          onUbahStatus: onUbahStatus,
          onLampirkanFoto: onLampirkanFoto,
        ),
      ),
    );
  }
}

class DetailPengajuanContent extends StatelessWidget {
  const DetailPengajuanContent({
    super.key,
    required this.item,
    required this.onUbahStatus,
    required this.onLampirkanFoto,
  });

  final PengajuanAlat item;
  final Future<void> Function(StatusPengajuan) onUbahStatus;
  final Future<void> Function(ImageSource) onLampirkanFoto;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.namaAlat, style: textTheme.headlineSmall),
            const SizedBox(height: 8),
            Chip(
              label: Text('Status: ${item.status.label}'),
              backgroundColor: scheme.secondaryContainer,
            ),
            const Divider(height: 24),
            Text('ID Pengajuan: ${item.id}'),
            const SizedBox(height: 4),
            Text('Pemohon: ${item.namaPemohon}'),
            const SizedBox(height: 4),
            Text('Email: ${item.email}'),
            const SizedBox(height: 4),
            Text('Tanggal Pinjam: ${item.tanggalPinjam}'),
            const SizedBox(height: 4),
            Text('Durasi: ${item.durasiJam} jam'),
            const SizedBox(height: 16),
            Text('Ubah Status:', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: StatusPengajuan.values.map((status) {
                return OutlinedButton(
                  onPressed: () => onUbahStatus(status),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(110, 48),
                  ),
                  child: Text(status.label),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Text('Lampiran Bukti Kondisi Alat:', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            if (item.lampiranFoto != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  item.lampiranFoto!,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 4),
              Text(item.namaFileFoto ?? 'lampiran.jpg', style: textTheme.bodySmall),
              const SizedBox(height: 8),
            ],
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => onLampirkanFoto(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Pilih dari Galeri'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(160, 48),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => onLampirkanFoto(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Ambil Foto'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(150, 48),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HalamanFormPengajuan extends StatefulWidget {
  const HalamanFormPengajuan({super.key, required this.repository});

  final PengajuanRepository repository;

  @override
  State<HalamanFormPengajuan> createState() => _HalamanFormPengajuanState();
}

class _HalamanFormPengajuanState extends State<HalamanFormPengajuan> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _alatController = TextEditingController();
  final _tanggalController = TextEditingController(text: '2026-12-30');
  final _durasiController = TextEditingController();
  bool _sedangMenyimpan = false;
  String? _errorSimpan;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _alatController.dispose();
    _tanggalController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (_sedangMenyimpan) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _sedangMenyimpan = true;
      _errorSimpan = null;
    });

    try {
      final baru = await widget.repository.tambah(
        namaPemohon: _namaController.text,
        email: _emailController.text,
        namaAlat: _alatController.text,
        tanggalPinjam: _tanggalController.text,
        durasiJam: int.parse(_durasiController.text.trim()),
      );
      if (!mounted) return;
      Navigator.of(context).pop(baru);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorSimpan = 'Gagal menyimpan pengajuan. Silakan coba lagi.';
        _sedangMenyimpan = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pengajuan Alat')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                key: const Key('input_nama'),
                controller: _namaController,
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
                decoration: const InputDecoration(
                  labelText: 'Nama Alat',
                  border: OutlineInputBorder(),
                ),
                validator: PengajuanValidator.validasiAlat,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('input_tanggal'),
                controller: _tanggalController,
                decoration: const InputDecoration(
                  labelText: 'Tanggal Pinjam (YYYY-MM-DD)',
                  border: OutlineInputBorder(),
                ),
                validator: PengajuanValidator.validasiTanggal,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('input_durasi'),
                controller: _durasiController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Durasi Pinjam (1–8 jam)',
                  border: OutlineInputBorder(),
                ),
                validator: PengajuanValidator.validasiDurasi,
              ),
              if (_errorSimpan != null) ...[
                const SizedBox(height: 12),
                Text(
                  _errorSimpan!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton(
                key: const Key('tombol_simpan'),
                onPressed: _sedangMenyimpan ? null : _simpan,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: Text(_sedangMenyimpan ? 'Menyimpan...' : 'Simpan Pengajuan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}