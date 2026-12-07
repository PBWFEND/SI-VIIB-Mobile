import 'package:flutter/material.dart';

import '../models/pesanan_model.dart';
import '../widgets/label_status_widget.dart';

/// Halaman detail pesanan yang menampilkan informasi lengkap dan aksi penyelesaian.
class HalamanDetailPesanan extends StatelessWidget {
  const HalamanDetailPesanan({
    super.key,
    required this.pesanan,
  });

  final Pesanan pesanan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pesanan')),
      body: Center(
        child: ConstrainedBox(
          // Aksesibilitas: batasi lebar konten di layar desktop/lebar.
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pesanan.pemesan,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                LabelStatusWidget(status: pesanan.status),
                const SizedBox(height: 24),
                Text('ID Pesanan: ${pesanan.id}'),
                Text('Total Berat: ${pesanan.beratKg} kg'),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 48, // Aksesibilitas: target sentuh minimal 48px.
                  child: FilledButton.icon(
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Tandai Selesai'),
                    onPressed: () {
                      // Mengembalikan data yang diperbarui ke halaman daftar.
                      Navigator.pop(
                        context,
                        pesanan.copyWith(status: StatusPesanan.selesai),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Status pesanan diperbarui!'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
