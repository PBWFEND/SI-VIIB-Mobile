import 'package:flutter/material.dart';

import '../theme/labkit_theme.dart';

class TampilanMemuat extends StatelessWidget {
  const TampilanMemuat({
    super.key,
    this.pesan = 'Memuat daftar pengajuan dari server...',
  });

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: AppSpacing.md),
            Text(
              pesan,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class TampilanKosong extends StatelessWidget {
  const TampilanKosong({
    super.key,
    required this.judul,
    required this.deskripsi,
    this.ikon = Icons.inbox_outlined,
    this.labelAksi,
    this.onAksi,
  });

  final String judul;
  final String deskripsi;
  final IconData ikon;
  final String? labelAksi;
  final VoidCallback? onAksi;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, size: 56, color: colorScheme.outline),
              const SizedBox(height: AppSpacing.md),
              Text(
                judul,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                deskripsi,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              if (labelAksi != null && onAksi != null) ...[
                const SizedBox(height: AppSpacing.md),
                OutlinedButton(
                  onPressed: onAksi,
                  child: Text(labelAksi!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class TampilanGagal extends StatelessWidget {
  const TampilanGagal({
    super.key,
    required this.pesan,
    required this.onCobaLagi,
  });

  final String pesan;
  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wifi_off_rounded, size: 56, color: colorScheme.error),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Gagal Memuat Data',
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.error,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                pesan,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton.icon(
                onPressed: onCobaLagi,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}