import 'package:flutter/material.dart';

import '../../../../models/data_pengajuan.dart';
import '../../../../models/status_pengajuan.dart';
import '../../../../state/labkit_controller.dart';
import '../../../../theme/labkit_theme.dart';
import '../../../../widgets/state_views.dart';
import '../../../../widgets/status_badge.dart';

class HalamanDetailPengajuan extends StatelessWidget {
  const HalamanDetailPengajuan({
    super.key,
    required this.controller,
    required this.pengajuanId,
  });

  final LabKitController controller;
  final String pengajuanId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pengajuan')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return PanelDetailPengajuan(
            controller: controller,
            pengajuanId: pengajuanId,
            onSetelahHapus: () => Navigator.of(context).maybePop(),
          );
        },
      ),
    );
  }
}

class PanelDetailPengajuan extends StatelessWidget {
  const PanelDetailPengajuan({
    super.key,
    required this.controller,
    required this.pengajuanId,
    this.onSetelahHapus,
  });

  final LabKitController controller;
  final String pengajuanId;
  final VoidCallback? onSetelahHapus;

  void _ubahStatus(
    BuildContext context,
    StatusPengajuan statusBaru, {
    String? catatan,
  }) {
    final berhasil = controller.ubahStatusPengajuan(
      pengajuanId,
      statusBaru,
      catatanLaboran: catatan,
    );
    if (!berhasil) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status pengajuan diperbarui menjadi ${statusBaru.label}.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _dialogTolak(BuildContext context) async {
    final catatan = await showDialog<String>(
      context: context,
      builder: (_) => const _DialogAlasanTolak(),
    );

    if (catatan == null || !context.mounted) return;
    _ubahStatus(
      context,
      StatusPengajuan.ditolak,
      catatan: catatan.trim().isEmpty ? null : catatan.trim(),
    );
  }

  Future<void> _konfirmasiHapus(
    BuildContext context,
    DataPengajuan pengajuan,
  ) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Pengajuan?'),
        content: Text(
          'Pengajuan alat "${pengajuan.namaAlat}" oleh ${pengajuan.namaPemohon} akan dihapus dari daftar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin != true || !context.mounted) return;

    final terhapus = controller.hapusPengajuan(pengajuan.id);
    if (!terhapus) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pengajuan "${pengajuan.namaAlat}" telah dihapus.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
    onSetelahHapus?.call();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final pengajuan = controller.cariPengajuanById(pengajuanId);

    if (pengajuan == null) {
      return TampilanKosong(
        ikon: Icons.assignment_late_outlined,
        judul: 'Pengajuan tidak ditemukan',
        deskripsi: 'Data mungkin sudah dihapus dari daftar.',
        labelAksi: onSetelahHapus == null ? null : 'Kembali',
        onAksi: onSetelahHapus,
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    StatusPengajuanBadge(status: pengajuan.status),
                    Text(
                      'ID: ${pengajuan.id}',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  pengajuan.namaAlat,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: AppSpacing.lg),
                _BarisInfo(label: 'Pemohon', nilai: pengajuan.namaPemohon),
                _BarisInfo(label: 'Email', nilai: pengajuan.emailPemohon),
                _BarisInfo(
                  label: 'Tanggal Pinjam',
                  nilai: pengajuan.tanggalPinjam,
                ),
                _BarisInfo(
                  label: 'Durasi',
                  nilai: '${pengajuan.durasiJam} jam',
                ),
                _BarisInfo(label: 'Keperluan', nilai: pengajuan.keperluan),
                if (pengajuan.catatanLaboran != null &&
                    pengajuan.catatanLaboran!.isNotEmpty)
                  _BarisInfo(
                    label: 'Catatan Laboran',
                    nilai: pengajuan.catatanLaboran!,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Tindakan Laboran (Simulasi Lokal)',
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            FilledButton.icon(
              onPressed: () => _ubahStatus(
                context,
                StatusPengajuan.disetujui,
                catatan: 'Pengajuan disetujui untuk jadwal praktikum.',
              ),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Setujui'),
            ),
            OutlinedButton.icon(
              onPressed: () => _dialogTolak(context),
              icon: const Icon(Icons.cancel_outlined),
              label: const Text('Tolak'),
            ),
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: colorScheme.error,
              ),
              onPressed: () => _konfirmasiHapus(context, pengajuan),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus'),
            ),
          ],
        ),
      ],
    );
  }
}

class _BarisInfo extends StatelessWidget {
  const _BarisInfo({
    required this.label,
    required this.nilai,
  });

  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(nilai, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _DialogAlasanTolak extends StatefulWidget {
  const _DialogAlasanTolak();

  @override
  State<_DialogAlasanTolak> createState() => _DialogAlasanTolakState();
}

class _DialogAlasanTolakState extends State<_DialogAlasanTolak> {
  final _catatanController = TextEditingController();

  @override
  void dispose() {
    _catatanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tolak Pengajuan'),
      content: TextField(
        controller: _catatanController,
        maxLines: 3,
        decoration: const InputDecoration(
          labelText: 'Catatan penolakan (opsional)',
          hintText: 'Contoh: Alat dipakai kelas lain di jam tersebut.',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(context).pop(_catatanController.text),
          child: const Text('Konfirmasi Tolak'),
        ),
      ],
    );
  }
}