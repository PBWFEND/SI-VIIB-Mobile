import 'package:flutter/material.dart';

import 'models/pesanan_jastip.dart';
import 'services/jastip_repository.dart';
import 'validators/jastip_validator.dart';

void main() {
  runApp(const AplikasiTitipBeliApp());
}

String formatRupiah(int nominal) {
  final negatif = nominal < 0;
  final teks = nominal.abs().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < teks.length; i++) {
    final sisa = teks.length - i;
    if (i > 0 && sisa % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(teks[i]);
  }
  return '${negatif ? '-Rp ' : 'Rp '}${buffer.toString()}';
}

class AplikasiTitipBeliApp extends StatelessWidget {
  const AplikasiTitipBeliApp({
    super.key,
    this.repositoryKustom,
  });

  final JastipRepository? repositoryKustom;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'TitipBeli — Sistem Informasi Jastip & Rekap Pre-Order',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      home: HalamanUtamaTitipBeli(repositoryKustom: repositoryKustom),
    );
  }
}

class HalamanUtamaTitipBeli extends StatefulWidget {
  const HalamanUtamaTitipBeli({
    super.key,
    this.repositoryKustom,
  });

  final JastipRepository? repositoryKustom;

  @override
  State<HalamanUtamaTitipBeli> createState() => _HalamanUtamaTitipBeliState();
}

class _HalamanUtamaTitipBeliState extends State<HalamanUtamaTitipBeli> {
  late final JastipRepository _repository;
  final TextEditingController _cariController = TextEditingController();

  bool _sedangMemuat = true;
  String? _pesanErrorMuat;
  StatusBarang? _filterStatus;
  String _kataKunciCari = '';
  List<PesananJastip> _semuaPesanan = [];
  String? _idTerpilih;

  @override
  void initState() {
    super.initState();
    _repository = widget.repositoryKustom ?? JastipRepository();
    _muatDaftarPesanan();
  }

  @override
  void dispose() {
    _cariController.dispose();
    super.dispose();
  }

  Future<void> _muatDaftarPesanan() async {
    setState(() {
      _sedangMemuat = true;
      _pesanErrorMuat = null;
    });

    try {
      final hasil = await _repository.ambilSemuaPesanan();
      if (!mounted) return;
      setState(() {
        _semuaPesanan = List<PesananJastip>.from(hasil);
        _sedangMemuat = false;
        if (_semuaPesanan.isNotEmpty) {
          final masihAda =
              _semuaPesanan.any((item) => item.id == _idTerpilih);
          if (!masihAda) {
            _idTerpilih = _semuaPesanan.first.id;
          }
        } else {
          _idTerpilih = null;
        }
      });
    } on LayananJastipException catch (e) {
      if (!mounted) return;
      setState(() {
        _sedangMemuat = false;
        _pesanErrorMuat = e.pesan;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sedangMemuat = false;
        _pesanErrorMuat = 'Terjadi kendala saat memuat daftar pesanan jastip.';
      });
    }
  }

  List<PesananJastip> get _pesananTersaring {
    return _semuaPesanan.where((item) {
      final cocokStatus =
          _filterStatus == null || item.statusBarang == _filterStatus;
      final q = _kataKunciCari.trim().toLowerCase();
      final cocokCari = q.isEmpty ||
          item.namaPemesan.toLowerCase().contains(q) ||
          item.namaBarang.toLowerCase().contains(q) ||
          item.id.toLowerCase().contains(q);
      return cocokStatus && cocokCari;
    }).toList();
  }

  int get _totalModalSemua {
    int total = 0;
    for (final item in _semuaPesanan) {
      total += item.totalModal;
    }
    return total;
  }

  int get _totalEstimasiLaba {
    int total = 0;
    for (final item in _semuaPesanan) {
      total += item.estimasiLaba;
    }
    return total;
  }

  int _hitungStatusBarang(StatusBarang target) {
    return _semuaPesanan.where((item) => item.statusBarang == target).length;
  }

  Future<void> _bukaFormPesanan() async {
    final PesananJastip? hasil = await Navigator.of(context).push<PesananJastip>(
      MaterialPageRoute<PesananJastip>(
        builder: (_) => HalamanFormPesanan(repository: _repository),
      ),
    );

    if (hasil != null && mounted) {
      await _muatDaftarPesanan();
      if (!mounted) return;
      setState(() {
        _idTerpilih = hasil.id;
        _filterStatus = null;
        _kataKunciCari = '';
        _cariController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pesanan ${hasil.id} (${hasil.namaBarang}) berhasil ditambahkan.',
          ),
        ),
      );
    }
  }

  Future<void> _ubahStatusBarang(String id, StatusBarang statusBaru) async {
    await _repository.ubahStatusBarang(id: id, statusBaru: statusBaru);
    await _muatDaftarPesanan();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('Status barang $id diperbarui menjadi ${statusBaru.label}.'),
      ),
    );
  }

  Future<void> _ubahStatusBayar(String id, StatusBayar statusBaru) async {
    await _repository.ubahStatusBayar(id: id, statusBaru: statusBaru);
    await _muatDaftarPesanan();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status pembayaran $id diperbarui menjadi ${statusBaru.label}.',
        ),
      ),
    );
  }

  Future<void> _hapusPesanan(String id) async {
    final bool? konfirmasi = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Pesanan Jastip?'),
        content: Text(
          'Pesanan $id akan dihapus permanen dari rekap pre-order.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              minimumSize: const Size(88, 48),
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi == true && mounted) {
      await _repository.hapusPesanan(id);
      await _muatDaftarPesanan();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pesanan $id telah dihapus.')),
      );
    }
  }

  Future<void> _bukaDetailLayarSempit(PesananJastip item) async {
    setState(() {
      _idTerpilih = item.id;
    });
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => HalamanDetailPesanan(
          idPesanan: item.id,
          repository: _repository,
          onUbahStatusBarang: (statusBaru) =>
              _ubahStatusBarang(item.id, statusBaru),
          onUbahStatusBayar: (statusBaru) =>
              _ubahStatusBayar(item.id, statusBaru),
          onHapus: () => _hapusPesanan(item.id),
        ),
      ),
    );
    if (mounted) {
      await _muatDaftarPesanan();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TitipBeli — Jastip & Pre-Order'),
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
        actions: [
          IconButton(
            key: const Key('btn_muat_ulang'),
            tooltip: 'Muat ulang daftar pesanan',
            onPressed: _muatDaftarPesanan,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool modeDuaKolom = constraints.maxWidth >= 720;

          if (_sedangMemuat) {
            return _bangunKeadaanMemuat();
          }

          if (_pesanErrorMuat != null) {
            return _bangunKeadaanGagal();
          }

          if (!modeDuaKolom) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _bangunKartuRekap(scheme),
                const SizedBox(height: 12),
                _bangunTombolTambah(),
                const SizedBox(height: 12),
                _bangunKolomCariDanFilter(),
                const SizedBox(height: 12),
                _bangunDaftarKartu(modeDuaKolom: false),
              ],
            );
          }

          final PesananJastip? terpilih = _idTerpilih == null
              ? null
              : _repository.cariBerdasarkanId(_idTerpilih!);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: ListView(
                    children: [
                      _bangunKartuRekap(scheme),
                      const SizedBox(height: 12),
                      _bangunTombolTambah(),
                      const SizedBox(height: 12),
                      _bangunKolomCariDanFilter(),
                      const SizedBox(height: 12),
                      _bangunDaftarKartu(modeDuaKolom: true),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 5,
                  child: SingleChildScrollView(
                    child: PanelDetailPesanan(
                      pesanan: terpilih,
                      onUbahStatusBarang: terpilih == null
                          ? null
                          : (statusBaru) =>
                              _ubahStatusBarang(terpilih.id, statusBaru),
                      onUbahStatusBayar: terpilih == null
                          ? null
                          : (statusBaru) =>
                              _ubahStatusBayar(terpilih.id, statusBaru),
                      onHapus: terpilih == null
                          ? null
                          : () => _hapusPesanan(terpilih.id),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _bangunKeadaanMemuat() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Memuat rekap pesanan jastip & pre-order...'),
          ],
        ),
      ),
    );
  }

  Widget _bangunKeadaanGagal() {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          color: scheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.cloud_off,
                  size: 40,
                  color: scheme.onErrorContainer,
                ),
                const SizedBox(height: 12),
                Text(
                  _pesanErrorMuat ?? 'Gagal memuat data.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: scheme.onErrorContainer),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  key: const Key('btn_coba_lagi'),
                  onPressed: _muatDaftarPesanan,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bangunKartuRekap(ColorScheme scheme) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      color: scheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ringkasan Rekap Pre-Order (${_semuaPesanan.length} Pesanan)',
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                _chipInfo(
                  'Modal Belanja: ${formatRupiah(_totalModalSemua)}',
                  scheme.secondaryContainer,
                  scheme.onSecondaryContainer,
                ),
                _chipInfo(
                  'Estimasi Laba: ${formatRupiah(_totalEstimasiLaba)}',
                  scheme.primaryContainer,
                  scheme.onPrimaryContainer,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _chipInfo(
                  'Belum Dibeli: ${_hitungStatusBarang(StatusBarang.belumDibeli)}',
                  StatusBarang.belumDibeli.warnaLatar(scheme),
                  StatusBarang.belumDibeli.warnaTeks(scheme),
                ),
                _chipInfo(
                  'Sudah Dibeli: ${_hitungStatusBarang(StatusBarang.sudahDibeli)}',
                  StatusBarang.sudahDibeli.warnaLatar(scheme),
                  StatusBarang.sudahDibeli.warnaTeks(scheme),
                ),
                _chipInfo(
                  'Diserahkan: ${_hitungStatusBarang(StatusBarang.diserahkan)}',
                  StatusBarang.diserahkan.warnaLatar(scheme),
                  StatusBarang.diserahkan.warnaTeks(scheme),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _chipInfo(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _bangunTombolTambah() {
    return FilledButton.icon(
      key: const Key('btn_tambah_pesanan'),
      onPressed: _bukaFormPesanan,
      icon: const Icon(Icons.add_shopping_cart),
      label: const Text('Catat Pesanan Jastip Baru'),
    );
  }

  Widget _bangunKolomCariDanFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          key: const Key('field_cari_pesanan'),
          controller: _cariController,
          decoration: InputDecoration(
            hintText: 'Cari nama pemesan, barang, atau kode JST...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _kataKunciCari.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Hapus kata kunci pencarian',
                    onPressed: () {
                      setState(() {
                        _kataKunciCari = '';
                        _cariController.clear();
                      });
                    },
                    icon: const Icon(Icons.clear),
                  ),
            border: const OutlineInputBorder(),
            isDense: true,
          ),
          onChanged: (nilai) {
            setState(() {
              _kataKunciCari = nilai;
            });
          },
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Semua'),
              selected: _filterStatus == null,
              onSelected: (_) {
                setState(() {
                  _filterStatus = null;
                });
              },
            ),
            ...StatusBarang.values.map(
              (status) => ChoiceChip(
                label: Text(status.label),
                selected: _filterStatus == status,
                onSelected: (_) {
                  setState(() {
                    _filterStatus = status;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _bangunDaftarKartu({required bool modeDuaKolom}) {
    final daftar = _pesananTersaring;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (daftar.isEmpty) {
      final bool sedangFilter =
          _filterStatus != null || _kataKunciCari.trim().isNotEmpty;
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(Icons.inbox_outlined, size: 40, color: scheme.outline),
              const SizedBox(height: 10),
              Text(
                sedangFilter
                    ? 'Tidak ada pesanan yang cocok dengan filter atau kata kunci pencarian.'
                    : 'Belum ada pesanan jastip yang tercatat pada sesi ini.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const Key('btn_aksi_kosong'),
                onPressed: sedangFilter
                    ? () {
                        setState(() {
                          _filterStatus = null;
                          _kataKunciCari = '';
                          _cariController.clear();
                        });
                      }
                    : _bukaFormPesanan,
                icon: Icon(sedangFilter ? Icons.filter_alt_off : Icons.add),
                label: Text(
                  sedangFilter
                      ? 'Reset Pencarian & Filter'
                      : 'Catat Pesanan Pertama',
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: daftar.map((item) {
        final bool dipilih = modeDuaKolom && item.id == _idTerpilih;

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Card(
            color: dipilih
                ? scheme.secondaryContainer.withValues(alpha: 0.45)
                : null,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                if (modeDuaKolom) {
                  setState(() {
                    _idTerpilih = item.id;
                  });
                } else {
                  _bukaDetailLayarSempit(item);
                }
              },
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${item.id} • ${item.namaBarang}',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _badgeStatusBarang(item.statusBarang, scheme),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pemesan: ${item.namaPemesan} (${item.jumlah} pcs • ${item.kategori})',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          'Tagihan: ${formatRupiah(item.totalJual)} (${item.statusBayar.label})',
                          style: textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'Laba: ${formatRupiah(item.estimasiLaba)}',
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _badgeStatusBarang(StatusBarang status, ColorScheme scheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: status.warnaLatar(scheme),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.ikon, size: 14, color: status.warnaTeks(scheme)),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              color: status.warnaTeks(scheme),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class PanelDetailPesanan extends StatelessWidget {
  const PanelDetailPesanan({
    super.key,
    required this.pesanan,
    this.onUbahStatusBarang,
    this.onUbahStatusBayar,
    this.onHapus,
  });

  final PesananJastip? pesanan;
  final ValueChanged<StatusBarang>? onUbahStatusBarang;
  final ValueChanged<StatusBayar>? onUbahStatusBayar;
  final VoidCallback? onHapus;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (pesanan == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Icon(Icons.receipt_long_outlined, size: 42, color: scheme.outline),
              const SizedBox(height: 10),
              Text(
                'Pilih salah satu pesanan jastip di sebelah kiri untuk melihat rincian harga dan memperbarui status.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    }

    final item = pesanan!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Detail Pesanan ${item.id}',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  key: const Key('btn_hapus_pesanan'),
                  tooltip: 'Hapus pesanan jastip',
                  onPressed: onHapus,
                  icon: Icon(Icons.delete_outline, color: scheme.error),
                ),
              ],
            ),
            const Divider(height: 20),
            _barisInfo('Nama Barang & Kategori',
                '${item.namaBarang} (${item.kategori})', textTheme),
            _barisInfo('Nama Pemesan & Kontak',
                '${item.namaPemesan} • ${item.kontakPemesan}', textTheme),
            _barisInfo(
              'Rincian Modal & Tagihan',
              '${item.jumlah} pcs × Modal ${formatRupiah(item.hargaModalSatuan)} = ${formatRupiah(item.totalModal)} | Tagihan: ${formatRupiah(item.totalJual)}',
              textTheme,
            ),
            _barisInfo(
              'Estimasi Laba Bersih',
              formatRupiah(item.estimasiLaba),
              textTheme,
            ),
            _barisInfo(
              'Catatan Tambahan',
              item.catatan ?? 'Tidak ada catatan khusus',
              textTheme,
            ),
            const SizedBox(height: 12),
            Text(
              'Perbarui Status Pembayaran',
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: StatusBayar.values.map((status) {
                final bool aktif = item.statusBayar == status;
                return OutlinedButton(
                  key: Key('btn_bayar_${status.name}'),
                  onPressed: aktif || onUbahStatusBayar == null
                      ? null
                      : () => onUbahStatusBayar!(status),
                  child: Text(status.label),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text(
              'Perbarui Status Barang',
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: StatusBarang.values.map((status) {
                final bool aktif = item.statusBarang == status;
                return OutlinedButton.icon(
                  key: Key('btn_barang_${status.name}'),
                  onPressed: aktif || onUbahStatusBarang == null
                      ? null
                      : () => onUbahStatusBarang!(status),
                  icon: Icon(status.ikon, size: 18),
                  label: Text(status.label),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _barisInfo(String label, String nilai, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.labelSmall),
          const SizedBox(height: 2),
          Text(
            nilai,
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class HalamanDetailPesanan extends StatefulWidget {
  const HalamanDetailPesanan({
    super.key,
    required this.idPesanan,
    required this.repository,
    required this.onUbahStatusBarang,
    required this.onUbahStatusBayar,
    required this.onHapus,
  });

  final String idPesanan;
  final JastipRepository repository;
  final Future<void> Function(StatusBarang) onUbahStatusBarang;
  final Future<void> Function(StatusBayar) onUbahStatusBayar;
  final Future<void> Function() onHapus;

  @override
  State<HalamanDetailPesanan> createState() => _HalamanDetailPesananState();
}

class _HalamanDetailPesananState extends State<HalamanDetailPesanan> {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pesanan = widget.repository.cariBerdasarkanId(widget.idPesanan);

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail ${widget.idPesanan}'),
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: PanelDetailPesanan(
          pesanan: pesanan,
          onUbahStatusBarang: (statusBaru) async {
            await widget.onUbahStatusBarang(statusBaru);
            if (mounted) {
              setState(() {});
            }
          },
          onUbahStatusBayar: (statusBaru) async {
            await widget.onUbahStatusBayar(statusBaru);
            if (mounted) {
              setState(() {});
            }
          },
          onHapus: () async {
            await widget.onHapus();
            if (mounted &&
                widget.repository.cariBerdasarkanId(widget.idPesanan) == null) {
              Navigator.of(context).pop();
            }
          },
        ),
      ),
    );
  }
}

class HalamanFormPesanan extends StatefulWidget {
  const HalamanFormPesanan({
    super.key,
    required this.repository,
  });

  final JastipRepository repository;

  @override
  State<HalamanFormPesanan> createState() => _HalamanFormPesananState();
}

class _HalamanFormPesananState extends State<HalamanFormPesanan> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaPemesanController = TextEditingController();
  final TextEditingController _kontakController = TextEditingController();
  final TextEditingController _namaBarangController = TextEditingController();
  final TextEditingController _jumlahController =
      TextEditingController(text: '1');
  final TextEditingController _hargaModalController = TextEditingController();
  final TextEditingController _hargaJualController = TextEditingController();
  final TextEditingController _catatanController = TextEditingController();

  static const List<String> _daftarKategori = [
    'Kuliner',
    'Skincare',
    'Fashion',
    'Buku & ATK',
    'Elektronik',
  ];

  String _kategoriTerpilih = 'Kuliner';
  StatusBayar _statusBayarTerpilih = StatusBayar.belumBayar;
  bool _sedangMenyimpan = false;

  @override
  void dispose() {
    _namaPemesanController.dispose();
    _kontakController.dispose();
    _namaBarangController.dispose();
    _jumlahController.dispose();
    _hargaModalController.dispose();
    _hargaJualController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  int get _pratinjauJumlah => int.tryParse(_jumlahController.text.trim()) ?? 0;

  int get _pratinjauModal =>
      (int.tryParse(_hargaModalController.text.trim()) ?? 0) * _pratinjauJumlah;

  int get _pratinjauTagihan =>
      (int.tryParse(_hargaJualController.text.trim()) ?? 0) * _pratinjauJumlah;

  int get _pratinjauLaba => _pratinjauTagihan - _pratinjauModal;

  Future<void> _simpanPesanan() async {
    if (_sedangMenyimpan) return;

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _sedangMenyimpan = true;
    });

    try {
      final hasil = await widget.repository.tambahPesanan(
        namaPemesan: _namaPemesanController.text.trim(),
        kontakPemesan: _kontakController.text.trim(),
        namaBarang: _namaBarangController.text.trim(),
        kategori: _kategoriTerpilih,
        jumlah: int.parse(_jumlahController.text.trim()),
        hargaModalSatuan: int.parse(_hargaModalController.text.trim()),
        hargaJualSatuan: int.parse(_hargaJualController.text.trim()),
        statusBayar: _statusBayarTerpilih,
        catatan: _catatanController.text.trim(),
      );

      if (!mounted) return;
      Navigator.of(context).pop(hasil);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal menyimpan pesanan jastip. Silakan coba lagi.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _sedangMenyimpan = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catat Pesanan Jastip Baru'),
        backgroundColor: scheme.primaryContainer,
        foregroundColor: scheme.onPrimaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        key: const Key('input_nama_pemesan'),
                        controller: _namaPemesanController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Pemesan *',
                          hintText: 'Contoh: Aulia Rahma',
                          border: OutlineInputBorder(),
                        ),
                        validator: JastipValidator.validasiNamaPemesan,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_kontak'),
                        controller: _kontakController,
                        decoration: const InputDecoration(
                          labelText: 'Kontak WhatsApp / Username *',
                          hintText: 'Contoh: 081234567890 atau @auliarahma',
                          border: OutlineInputBorder(),
                        ),
                        validator: JastipValidator.validasiKontak,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_nama_barang'),
                        controller: _namaBarangController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Barang Titipan *',
                          hintText: 'Contoh: Brownies Panggang Almond',
                          border: OutlineInputBorder(),
                        ),
                        validator: JastipValidator.validasiNamaBarang,
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: _kategoriTerpilih,
                        decoration: const InputDecoration(
                          labelText: 'Kategori Barang',
                          border: OutlineInputBorder(),
                        ),
                        items: _daftarKategori
                            .map(
                              (kat) => DropdownMenuItem<String>(
                                value: kat,
                                child: Text(kat),
                              ),
                            )
                            .toList(),
                        onChanged: (nilai) {
                          if (nilai != null) {
                            setState(() {
                              _kategoriTerpilih = nilai;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_jumlah'),
                        controller: _jumlahController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jumlah (pcs) *',
                          border: OutlineInputBorder(),
                        ),
                        validator: JastipValidator.validasiJumlah,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_harga_modal'),
                        controller: _hargaModalController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Harga Modal Satuan (Rp) *',
                          hintText: 'Contoh: 50000',
                          border: OutlineInputBorder(),
                        ),
                        validator: JastipValidator.validasiHargaModal,
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_harga_jual'),
                        controller: _hargaJualController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Harga Jual Satuan + Jasa (Rp) *',
                          hintText: 'Contoh: 60000',
                          border: OutlineInputBorder(),
                        ),
                        validator: (val) => JastipValidator.validasiHargaJual(
                          val,
                          _hargaModalController.text,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<StatusBayar>(
                        initialValue: _statusBayarTerpilih,
                        decoration: const InputDecoration(
                          labelText: 'Status Pembayaran Awal',
                          border: OutlineInputBorder(),
                        ),
                        items: StatusBayar.values
                            .map(
                              (st) => DropdownMenuItem<StatusBayar>(
                                value: st,
                                child: Text(st.label),
                              ),
                            )
                            .toList(),
                        onChanged: (nilai) {
                          if (nilai != null) {
                            setState(() {
                              _statusBayarTerpilih = nilai;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('input_catatan'),
                        controller: _catatanController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Catatan Varian / Titipan (Opsional)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: scheme.outlineVariant),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kalkulasi Otomatis Pesanan',
                              style: textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Total Modal: ${formatRupiah(_pratinjauModal)} • Total Tagihan: ${formatRupiah(_pratinjauTagihan)}',
                              style: textTheme.bodySmall,
                            ),
                            Text(
                              'Estimasi Laba: ${formatRupiah(_pratinjauLaba)}',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        key: const Key('btn_simpan_pesanan'),
                        onPressed: _sedangMenyimpan ? null : _simpanPesanan,
                        icon: _sedangMenyimpan
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.save),
                        label: Text(
                          _sedangMenyimpan
                              ? 'Menyimpan Pesanan...'
                              : 'Simpan Pesanan Jastip',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
