import 'package:flutter/material.dart';

import '../models/pesanan_model.dart';

/// Widget lencana untuk menampilkan status pesanan dengan warna semantik Material 3.
class LabelStatusWidget extends StatelessWidget {
  const LabelStatusWidget({
    super.key,
    required this.status,
  });

  final StatusPesanan status;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final (Color latar, Color teks) = switch (status) {
      StatusPesanan.diproses => (
          skema.secondaryContainer,
          skema.onSecondaryContainer,
        ),
      StatusPesanan.dikirim => (
          skema.primaryContainer,
          skema.onPrimaryContainer,
        ),
      StatusPesanan.selesai => (
          skema.tertiaryContainer,
          skema.onTertiaryContainer,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status.label,
        style: TextStyle(color: teks, fontSize: 12),
      ),
    );
  }
}
