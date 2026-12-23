import 'package:flutter/material.dart';

import '../../../../models/data_pengajuan.dart';
import '../../../../models/status_pengajuan.dart';
import '../../../../state/labkit_controller.dart';
import '../../../../theme/labkit_theme.dart';
import '../../../../widgets/state_views.dart';
import '../../../../widgets/status_badge.dart';
import 'halaman_detail_pengajuan.dart';

class HalamanPengajuan extends StatefulWidget {
  const HalamanPengajuan({
    super.key,
    required this.controller,
  });

  final LabKitController controller;

  @override
  State<HalamanPengajuan> createState() => _HalamanPengajuanState();
}

class _HalamanPengajuanState extends State<HalamanPengajuan> {
  String? _selectedId;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        if (widget.controller.sedangMemuat) {
          return const TampilanMemuat();
        }

        if (widget.controller.pesanError != null) {
          return TampilanGagal(
            pesan: widget.controller.pesanError!,
            onCobaLagi: widget.controller.muatDataPengajuan,
          );
        }

        final semua = widget.controller.semuaPengajuan;
        final items = widget.controller.daftarPengajuanTersaring;

        if (semua.isEmpty) {
          return TampilanKosong(
            ikon: Icons.inbox_outlined,
            judul: 'Belum ada data pengajuan',
            deskripsi:
                'Tambahkan pengajuan peminjaman baru agar tampil di daftar ini.',
            labelAksi: 'Ajukan Pinjam',
            onAksi: () => Navigator.of(context).pushNamed('/form-pengajuan'),
          );
        }

        String? idAktif = _selectedId;
        if (idAktif == null || !items.any((item) => item.id == idAktif)) {
          idAktif = items.isNotEmpty ? items.first.id : null;
        }

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final duaKolom =
                    constraints.maxWidth >= AppSpacing.breakpointDuaKolom;

                final panelDaftar = _bangunPanelDaftar(
                  items: items,
                  duaKolom: duaKolom,
                  idAktif: idAktif,
                );

                if (!duaKolom) {
                  return RefreshIndicator(
                    onRefresh: widget.controller.muatDataPengajuan,
                    child: panelDaftar,
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: RefreshIndicator(
                        onRefresh: widget.controller.muatDataPengajuan,
                        child: panelDaftar,
                      ),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      flex: 6,
                      child: idAktif == null
                          ? const TampilanKosong(
                              ikon: Icons.filter_list_off,
                              judul: 'Tidak ada item terpilih',
                              deskripsi:
                                  'Ubah filter status untuk melihat detail pengajuan.',
                            )
                          : PanelDetailPengajuan(
                              controller: widget.controller,
                              pengajuanId: idAktif,
                              onSetelahHapus: () {
                                setState(() {
                                  _selectedId = null;
                                });
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _bangunPanelDaftar({
    required List<DataPengajuan> items,
    required bool duaKolom,
    required String? idAktif,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        96,
      ),
      children: [
        Text(
          'Riwayat & Status Peminjaman',
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Filter status tidak mengubah data asli. Ketuk item untuk melihat detail atau memproses persetujuan.',
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            FilterChip(
              label: Text('Semua (${widget.controller.semuaPengajuan.length})'),
              selected: widget.controller.filterStatus == null,
              onSelected: (_) => widget.controller.aturFilterStatus(null),
            ),
            ...StatusPengajuan.values.map(
              (status) => FilterChip(
                label: Text(
                  '${status.label} (${widget.controller.hitungStatus(status)})',
                ),
                selected: widget.controller.filterStatus == status,
                onSelected: (_) => widget.controller.aturFilterStatus(status),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: TampilanKosong(
              ikon: Icons.filter_list_off,
              judul: 'Tidak ada data pada filter ini',
              deskripsi:
                  'Belum ada pengajuan dengan status "${widget.controller.filterStatus?.label ?? ''}".',
              labelAksi: 'Reset Filter',
              onAksi: widget.controller.resetFilterPengajuan,
            ),
          )
        else
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _KartuPengajuan(
                item: item,
                terpilih: duaKolom && item.id == idAktif,
                onTap: () {
                  if (duaKolom) {
                    setState(() {
                      _selectedId = item.id;
                    });
                  } else {
                    Navigator.of(context).pushNamed(
                      '/detail-pengajuan',
                      arguments: item.id,
                    );
                  }
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _KartuPengajuan extends StatelessWidget {
  const _KartuPengajuan({
    required this.item,
    required this.terpilih,
    required this.onTap,
  });

  final DataPengajuan item;
  final bool terpilih;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: terpilih
            ? BorderSide(color: colorScheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    item.namaAlat,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  StatusPengajuanBadge(status: item.status),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Pemohon: ${item.namaPemohon}',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${item.tanggalPinjam} • ${item.durasiJam} jam',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                item.keperluan,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}