import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- MODEL DATA ---
enum StatusPesanan { diproses('Diproses'), dikirim('Dikirim'), selesai('Selesai');
  const StatusPesanan(this.label);
  final String label;
}

class Pesanan {
  const Pesanan({required this.id, required this.pemesan, required this.beratKg, required this.status});
  final String id;
  final String pemesan;
  final int beratKg;
  final StatusPesanan status;

  Pesanan copyWith({StatusPesanan? status}) {
    return Pesanan(id: id, pemesan: pemesan, beratKg: beratKg, status: status ?? this.status);
  }
}

// --- APP UTAMA ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Candidate Release BSM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HalamanDaftarPesanan(),
    );
  }
}

// --- HALAMAN DAFTAR ---
class HalamanDaftarPesanan extends StatefulWidget {
  const HalamanDaftarPesanan({super.key});

  @override
  State<HalamanDaftarPesanan> createState() => _HalamanDaftarPesananState();
}

class _HalamanDaftarPesananState extends State<HalamanDaftarPesanan> {
  // Mock data sebagai sumber data tunggal
  final List<Pesanan> _daftarPesanan = [
    const Pesanan(id: 'PSN-01', pemesan: 'Rani', beratKg: 50, status: StatusPesanan.diproses),
    const Pesanan(id: 'PSN-02', pemesan: 'Budi', beratKg: 100, status: StatusPesanan.dikirim),
    const Pesanan(id: 'PSN-03', pemesan: 'Toko Makmur', beratKg: 250, status: StatusPesanan.selesai),
    const Pesanan(id: 'PSN-04', pemesan: 'Ibu Siti', beratKg: 25, status: StatusPesanan.diproses),
  ];

  StatusPesanan? _filterStatus;

  List<Pesanan> get _daftarTampil {
    if (_filterStatus == null) return _daftarPesanan;
    return _daftarPesanan.where((p) => p.status == _filterStatus).toList();
  }

  void _bukaDetail(Pesanan pesanan, int index) async {
    final hasil = await Navigator.push<Pesanan>(
      context,
      MaterialPageRoute(builder: (context) => HalamanDetailPesanan(pesanan: pesanan)),
    );

    if (hasil != null) {
      setState(() {
        // Update state daftar agar sinkron dengan detail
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
            // RESPONSIVE: Jika lebar >= 720, gunakan 2 kolom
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
            } else {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _bangunPanelFilter(),
                  const SizedBox(height: 16),
                  _bangunDaftarPesanan(),
                ],
              );
            }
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
      return const Center(child: Padding(
        padding: EdgeInsets.all(32),
        child: Text('Tidak ada pesanan untuk filter ini.'),
      ));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Agar bisa digabung dalam ListView induk di mobile
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final pesanan = data[index];
        return Card(
          child: ListTile(
            onTap: () => _bukaDetail(pesanan, index),
            leading: CircleAvatar(child: Text(pesanan.id.substring(pesanan.id.length - 2))),
            title: Text(pesanan.pemesan),
            subtitle: Text('${pesanan.beratKg} kg'),
            trailing: _LabelStatus(status: pesanan.status),
          ),
        );
      },
    );
  }
}

// --- HALAMAN DETAIL ---
class HalamanDetailPesanan extends StatelessWidget {
  const HalamanDetailPesanan({super.key, required this.pesanan});
  final Pesanan pesanan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pesanan')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600), // Aksesibilitas: batasi lebar konten di desktop
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pesanan.pemesan, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                _LabelStatus(status: pesanan.status),
                const SizedBox(height: 24),
                Text('ID Pesanan: ${pesanan.id}'),
                Text('Total Berat: ${pesanan.beratKg} kg'),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 48, // Aksesibilitas: target sentuh min 48px
                  child: FilledButton.icon(
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Tandai Selesai'),
                    onPressed: () {
                      // Mengembalikan data yang diubah ke halaman daftar
                      Navigator.pop(context, pesanan.copyWith(status: StatusPesanan.selesai));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Status pesanan diperbarui!')),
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

// --- WIDGET BANTUAN ---
class _LabelStatus extends StatelessWidget {
  const _LabelStatus({required this.status});
  final StatusPesanan status;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final (Color latar, Color teks) = switch (status) {
      StatusPesanan.diproses => (skema.secondaryContainer, skema.onSecondaryContainer),
      StatusPesanan.dikirim => (skema.primaryContainer, skema.onPrimaryContainer),
      StatusPesanan.selesai => (skema.tertiaryContainer, skema.onTertiaryContainer),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: latar, borderRadius: BorderRadius.circular(999)),
      child: Text(status.label, style: TextStyle(color: teks, fontSize: 12)),
    );
  }
}