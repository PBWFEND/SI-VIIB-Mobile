import 'package:flutter/material.dart';

import 'models/data_pengajuan.dart';
import 'services/integrasi_service.dart';

void main() {
  runApp(const LabKitIntegrasiApp());
}

class LabKitIntegrasiApp extends StatelessWidget {
  const LabKitIntegrasiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile — Integrasi Proses Bisnis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanIntegrasiPengajuan(),
    );
  }
}

class HalamanIntegrasiPengajuan extends StatefulWidget {
  const HalamanIntegrasiPengajuan({super.key});

  @override
  State<HalamanIntegrasiPengajuan> createState() =>
      _HalamanIntegrasiPengajuanState();
}

class _HalamanIntegrasiPengajuanState extends State<HalamanIntegrasiPengajuan> {
  bool _sedangMemuat = true;
  String? _pesanError;
  List<DataPengajuanRingkas> _daftarPengajuan = [];
  StatusPengajuan? _filterStatus;

  @override
  void initState() {
    super.initState();
    _muatDataTerintegrasi();
  }

  Future<void> _muatDataTerintegrasi() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await IntegrasiService.ambilDataPengajuanTerintegrasi();
      if (!mounted) return;
      setState(() {
        _daftarPengajuan = hasil;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  void _ubahStatusProses(int idPengajuan, StatusPengajuan statusBaru) {
    setState(() {
      final index =
          _daftarPengajuan.indexWhere((item) => item.id == idPengajuan);
      if (index != -1) {
        _daftarPengajuan[index] =
            _daftarPengajuan[index].copyWith(status: statusBaru);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status pengajuan #$idPengajuan diperbarui menjadi "${statusBaru.label}".',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  List<DataPengajuanRingkas> get _daftarTersaring {
    if (_filterStatus == null) return _daftarPengajuan;
    return _daftarPengajuan
        .where((item) => item.status == _filterStatus)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Integrasi Pengajuan Alat Lab'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            tooltip: 'Muat ulang data',
            onPressed: _sedangMemuat ? null : _muatDataTerintegrasi,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _bangunIsiHalaman(colorScheme, textTheme),
    );
  }

  Widget _bangunIsiHalaman(ColorScheme colorScheme, TextTheme textTheme) {
    // 1. State Loading
    if (_sedangMemuat) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Menggabungkan data pemohon, alat, dan pengajuan...'),
          ],
        ),
      );
    }

    // 2. State Error Request + Tombol Coba Lagi
    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: 64,
                color: colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Integrasi Data Gagal',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.error,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _pesanError!,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _muatDataTerintegrasi,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. State Data Kosong dari Server
    if (_daftarPengajuan.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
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
                'Belum Ada Pengajuan Peminjaman',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Data pengajuan alat laboratorium saat ini masih kosong.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: _muatDataTerintegrasi,
                icon: const Icon(Icons.refresh),
                label: const Text('Muat Ulang'),
              ),
            ],
          ),
        ),
      );
    }

    // 4. State Data Berhasil Dimuat
    final daftarTampil = _daftarTersaring;

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: Row(
            children: [
              FilterChip(
                label: Text('Semua (${_daftarPengajuan.length})'),
                selected: _filterStatus == null,
                onSelected: (_) => setState(() => _filterStatus = null),
              ),
              const SizedBox(width: 8),
              ...StatusPengajuan.values.map(
                (status) => Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(status.label),
                    selected: _filterStatus == status,
                    onSelected: (_) => setState(() => _filterStatus = status),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: daftarTampil.isEmpty
              ? const Center(
                  child: Text('Tidak ada pengajuan dengan status terpilih.'),
                )
              : RefreshIndicator(
                  onRefresh: _muatDataTerintegrasi,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12.0),
                    itemCount: daftarTampil.length,
                    itemBuilder: (context, index) {
                      final item = daftarTampil[index];
                      return _KartuPengajuanTerintegrasi(
                        item: item,
                        onUbahStatus: (statusBaru) =>
                            _ubahStatusProses(item.id, statusBaru),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}

class _KartuPengajuanTerintegrasi extends StatelessWidget {
  const _KartuPengajuanTerintegrasi({
    required this.item,
    required this.onUbahStatus,
  });

  final DataPengajuanRingkas item;
  final ValueChanged<StatusPengajuan> onUbahStatus;

  Color _warnaLatarStatus(ColorScheme scheme) {
    switch (item.status) {
      case StatusPengajuan.disetujui:
        return scheme.primaryContainer;
      case StatusPengajuan.ditolak:
        return scheme.errorContainer;
      case StatusPengajuan.menunggu:
        return scheme.secondaryContainer;
    }
  }

  Color _warnaTeksStatus(ColorScheme scheme) {
    switch (item.status) {
      case StatusPengajuan.disetujui:
        return scheme.onPrimaryContainer;
      case StatusPengajuan.ditolak:
        return scheme.onErrorContainer;
      case StatusPengajuan.menunggu:
        return scheme.onSecondaryContainer;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colorScheme.primaryContainer,
                  child: Text(
                    '#${item.id}',
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.namaPemohon,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        item.emailPemohon,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: _warnaLatarStatus(colorScheme),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Text(
                    item.status.label,
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _warnaTeksStatus(colorScheme),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Alat: ${item.namaAlat}',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Keperluan: ${item.keperluan}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const Divider(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: item.status == StatusPengajuan.disetujui
                      ? null
                      : () => onUbahStatus(StatusPengajuan.disetujui),
                  icon: const Icon(Icons.check_circle_outline, size: 18),
                  label: const Text('Setujui'),
                ),
                TextButton.icon(
                  onPressed: item.status == StatusPengajuan.ditolak
                      ? null
                      : () => onUbahStatus(StatusPengajuan.ditolak),
                  icon: const Icon(Icons.cancel_outlined, size: 18),
                  label: const Text('Tolak'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}