import 'package:flutter/material.dart';

import '../../../../models/data_alat.dart';
import '../../../../models/status_pengajuan.dart';
import '../../../../state/labkit_controller.dart';
import '../../../../theme/labkit_theme.dart';
import '../../../../widgets/state_views.dart';
import '../../../../widgets/status_badge.dart';

class HalamanKatalog extends StatefulWidget {
  const HalamanKatalog({
    super.key,
    required this.controller,
  });

  final LabKitController controller;

  @override
  State<HalamanKatalog> createState() => _HalamanKatalogState();
}

class _HalamanKatalogState extends State<HalamanKatalog> {
  final _cariController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cariController.text = widget.controller.kataKunciKatalog;
  }

  @override
  void dispose() {
    _cariController.dispose();
    super.dispose();
  }

  void _resetFilter() {
    _cariController.clear();
    widget.controller.resetFilterKatalog();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final alatTersaring = widget.controller.daftarAlatTersaring;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final duaKolom =
                    constraints.maxWidth >= AppSpacing.breakpointDuaKolom;

                return ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.md,
                    96,
                  ),
                  children: [
                    Text(
                      'Inventaris Alat Laboratorium',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Periksa ketersediaan perangkat sebelum mengajukan peminjaman.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextField(
                      controller: _cariController,
                      decoration: InputDecoration(
                        labelText: 'Cari nama atau kategori alat',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _cariController.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'Hapus kata kunci',
                                onPressed: () {
                                  _cariController.clear();
                                  widget.controller.aturKataKunciKatalog('');
                                },
                                icon: const Icon(Icons.clear),
                              ),
                      ),
                      onChanged: widget.controller.aturKataKunciKatalog,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        FilterChip(
                          label: Text(
                            'Semua (${widget.controller.semuaAlat.length})',
                          ),
                          selected: widget.controller.filterStatusAlat == null,
                          onSelected: (_) =>
                              widget.controller.aturFilterStatusAlat(null),
                        ),
                        ...StatusAlat.values.map(
                          (status) => FilterChip(
                            label: Text(status.label),
                            selected:
                                widget.controller.filterStatusAlat == status,
                            onSelected: (_) =>
                                widget.controller.aturFilterStatusAlat(status),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (alatTersaring.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.lg,
                        ),
                        child: TampilanKosong(
                          ikon: Icons.search_off,
                          judul: 'Alat tidak ditemukan',
                          deskripsi:
                              'Tidak ada alat yang cocok dengan kata kunci atau filter status saat ini.',
                          labelAksi: 'Reset Filter',
                          onAksi: _resetFilter,
                        ),
                      )
                    else if (!duaKolom)
                      ...alatTersaring.map(
                        (alat) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: _KartuAlat(alat: alat),
                        ),
                      )
                    else
                      ..._bangunBarisDuaKolom(alatTersaring),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  List<Widget> _bangunBarisDuaKolom(List<DataAlat> items) {
    final baris = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      final kiri = items[i];
      final kanan = i + 1 < items.length ? items[i + 1] : null;
      baris.add(
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _KartuAlat(alat: kiri)),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: kanan == null
                    ? const SizedBox.shrink()
                    : _KartuAlat(alat: kanan),
              ),
            ],
          ),
        ),
      );
    }
    return baris;
  }
}

class _KartuAlat extends StatelessWidget {
  const _KartuAlat({required this.alat});

  final DataAlat alat;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.of(context).pushNamed('/detail-alat', arguments: alat.id);
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(
                    alat.kategori,
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                  StatusAlatBadge(status: alat.status),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                alat.namaAlat,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                alat.spesifikasi,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}