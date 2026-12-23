import 'package:flutter/material.dart';

import '../../../../models/status_pengajuan.dart';

class StatusPengajuanBadge extends StatelessWidget {
  const StatusPengajuanBadge({
    super.key,
    required this.status,
  });

  final StatusPengajuan status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final Color bg;
    final Color fg;
    final IconData ikon;

    switch (status) {
      case StatusPengajuan.disetujui:
        bg = colorScheme.primaryContainer;
        fg = colorScheme.onPrimaryContainer;
        ikon = Icons.check_circle_outline;
      case StatusPengajuan.ditolak:
        bg = colorScheme.errorContainer;
        fg = colorScheme.onErrorContainer;
        ikon = Icons.cancel_outlined;
      case StatusPengajuan.menunggu:
        bg = colorScheme.secondaryContainer;
        fg = colorScheme.onSecondaryContainer;
        ikon = Icons.schedule_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class StatusAlatBadge extends StatelessWidget {
  const StatusAlatBadge({
    super.key,
    required this.status,
  });

  final StatusAlat status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final Color bg;
    final Color fg;
    final IconData ikon;

    switch (status) {
      case StatusAlat.tersedia:
        bg = colorScheme.primaryContainer;
        fg = colorScheme.onPrimaryContainer;
        ikon = Icons.check_circle_outline;
      case StatusAlat.dipinjam:
        bg = colorScheme.secondaryContainer;
        fg = colorScheme.onSecondaryContainer;
        ikon = Icons.assignment_ind_outlined;
      case StatusAlat.perbaikan:
        bg = colorScheme.errorContainer;
        fg = colorScheme.onErrorContainer;
        ikon = Icons.build_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}