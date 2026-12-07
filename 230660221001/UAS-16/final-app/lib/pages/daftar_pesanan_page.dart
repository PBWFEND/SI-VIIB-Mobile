import 'package:flutter/material.dart';

import '../models/pesanan_model.dart';
import '../widgets/label_status_widget.dart';
import 'detail_pesanan_page.dart';

/// Halaman utama daftar pesanan beras Pabrik BSM dengan tata letak responsif.
class HalamanDaftarPesanan extends StatefulWidget {
  const HalamanDaftarPesanan({super.key});

  @override
  State<HalamanDaftarPesanan> createState() => _HalamanDaftarPesananState();
}

class _HalamanDaftarPesananState extends State<HalamanDaftarPesanan> {
  // Mock data sebagai sumber data tunggal.
  final List<Pesanan> _daftarPesanan = [
    const Pesanan(
      id: 'PSN-01',
      pemesan: 'Rani',
      beratKg: 50,
      status: StatusPesanan.diproses,
    ),
    const Pesanan(
      id: 'PSN-02',
      pemesan: 'Budi',
      beratKg: 100,
      status: StatusPesanan.dikirim,
    ),
    const Pesanan(
      id: 'PSN-03',
      pemesan: 'Toko Makmur',
      beratKg: 250,
      status: StatusPesanan.selesai,
    ),
    const Pesanan(
      id: 'PSN-04',
      pemesan: 'Ibu Siti',
      beratKg: 25,
      status: StatusPesanan.diproses,
    ),
  ];

  StatusPesanan? _filterStatus;

  List<Pesanan> get _daftarTampil {
    if (_filterStatus == null) return _daftarPesanan;
    return _daftarPesanan.where((p) => p.status == _filterStatus).toList();
  }

  Future<void> _bukaDetail(Pesanan pesanan) async {
    final hasil = await Navigator.push<Pesanan>(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanDetailPesanan(pesanan: pesanan),
      ),
    );

    if (hasil != null && mounted) {
      setState(() {
        // Sinkronisasi state daftar agar sesuai dengan perubahan di detail.
        final asliIndex = _daftarPesanan.indexWhere((p) => p.id == hasil.id);
        if (asliIndex != -1) {
          _daftarPesanan[asliIndex] = hasil;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pesanan BSM')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Responsif: jika lebar >= 720, gunakan tata letak 2 kolom.
            final isDesktop = constraints.maxWidth >= 720;

            if (isDesktop) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 300, child: _bangunPanelFilter()),
                  const VerticalDivider(width: 1),
                  Expanded(child: _bangunDaftarPesanan()),
                ],
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _bangunPanelFilter(),
                const SizedBox(height: 16),
                _bangunDaftarPesanan(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _bangunPanelFilter() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter Status', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Semua'),
                  selected: _filterStatus == null,
                  onSelected: (_) => setState(() => _filterStatus = null),
                ),
                for (final status in StatusPesanan.values)
                  FilterChip(
                    label: Text(status.label),
                    selected: _filterStatus == status,
                    onSelected: (_) => setState(() => _filterStatus = status),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bangunDaftarPesanan() {
    final data = _daftarTampil;
    if (data.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Tidak ada pesanan untuk filter ini.'),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      // Agar daftar dapat menyatu dalam ListView induk pada tampilan mobile.
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final pesanan = data[index];
        return Card(
          child: ListTile(
            onTap: () => _bukaDetail(pesanan),
            leading: CircleAvatar(
              child: Text(pesanan.id.substring(pesanan.id.length - 2)),
            ),
            title: Text(pesanan.pemesan),
            subtitle: Text('${pesanan.beratKg} kg'),
            trailing: LabelStatusWidget(status: pesanan.status),
          ),
        );
      },
    );
  }
}
