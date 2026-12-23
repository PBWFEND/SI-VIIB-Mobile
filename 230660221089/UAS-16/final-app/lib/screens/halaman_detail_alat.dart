import 'package:flutter/material.dart';

import '../../../../models/status_pengajuan.dart';
import '../../../../state/labkit_controller.dart';
import '../../../../theme/labkit_theme.dart';
import '../../../../widgets/state_views.dart';
import '../../../../widgets/status_badge.dart';

class HalamanDetailAlat extends StatelessWidget {
  const HalamanDetailAlat({
    super.key,
    required this.controller,
    required this.alatId,
  });

  final LabKitController controller;
  final int alatId;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final alat = controller.cariAlatById(alatId);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Alat Laboratorium')),
      body: alat == null
          ? TampilanKosong(
              ikon: Icons.devices_other_outlined,
              judul: 'Alat tidak ditemukan',
              deskripsi:
                  'Data alat dengan ID $alatId tidak tersedia pada katalog.',
              labelAksi: 'Kembali',
              onAksi: () => Navigator.of(context).maybePop(),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StatusAlatBadge(status: alat.status),
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              alat.namaAlat,
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Kategori: ${alat.kategori}',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.primary,
                              ),
                            ),
                            const Divider(height: AppSpacing.lg),
                            Text(
                              'Spesifikasi',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              alat.spesifikasi,
                              style: textTheme.bodyMedium,
                            ),
                            if (alat.status != StatusAlat.tersedia) ...[
                              const SizedBox(height: AppSpacing.md),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(AppSpacing.md),
                                decoration: BoxDecoration(
                                  color: colorScheme.errorContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Alat sedang berstatus ${alat.status.label} sehingga belum dapat diajukan untuk peminjaman.',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onErrorContainer,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: alat.status == StatusAlat.tersedia
                          ? () {
                              Navigator.of(context).pushNamed(
                                '/form-pengajuan',
                                arguments: alat.id,
                              );
                            }
                          : null,
                      icon: const Icon(Icons.assignment_add),
                      label: const Text('Ajukan Peminjaman Alat Ini'),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('Kembali ke Katalog'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}