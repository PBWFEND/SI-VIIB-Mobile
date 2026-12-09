// Tugas 10 — Halaman Integrasi Data & Proses Bisnis Sistem Informasi (Kumo Mentai)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'models/model_integrasi.dart';
import 'services/integrasi_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — Integrasi Proses Bisnis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HalamanIntegrasiPesanan(),
    );
  }
}

/// Halaman utama yang menampilkan hasil integrasi 3 endpoint dan status proses bisnis.
class HalamanIntegrasiPesanan extends StatefulWidget {
  const HalamanIntegrasiPesanan({super.key});

  @override
  State<HalamanIntegrasiPesanan> createState() =>
      _HalamanIntegrasiPesananState();
}

class _HalamanIntegrasiPesananState extends State<HalamanIntegrasiPesanan> {
  bool _sedangMemuat = true;
  String? _pesanError;
  List<PesananTerintegrasi> _semuaPesanan = [];
  StatusPesanan? _filterStatus;

  @override
  void initState() {
    super.initState();
    _muatDataTerintegrasi();
  }

  /// Memanggil service layer untuk menggabungkan data Pelanggan, Menu, dan Pesanan.
  Future<void> _muatDataTerintegrasi() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil =
          await IntegrasiKumoMentaiService.ambilPesananTerintegrasi();
      if (!mounted) return;
      setState(() {
        _semuaPesanan = hasil;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  /// Menjalankan aturan transisi status proses bisnis dapur melalui service layer.
  void _lanjutkanStatusPesanan(int idPesanan) {
    setState(() {
      final index =
          _semuaPesanan.indexWhere((item) => item.idPesanan == idPesanan);
      if (index != -1) {
        final diperbarui = IntegrasiKumoMentaiService.prosesTahapPesanan(
          _semuaPesanan[index],
        );
        _semuaPesanan[index] = diperbarui;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Pesanan #${diperbarui.idPesanan} (${diperbarui.namaPelanggan}) -> ${AturanProsesPesanan.label(diperbarui.status)}',
            ),
          ),
        );
      }
    });
  }

  List<PesananTerintegrasi> get _pesananTersaring {
    if (_filterStatus == null) {
      return _semuaPesanan;
    }
    return _semuaPesanan
        .where((item) => item.status == _filterStatus)
        .toList();
  }

  Color _warnaLatarStatus(ColorScheme colorScheme, StatusPesanan status) {
    switch (status) {
      case StatusPesanan.selesai:
        return colorScheme.tertiaryContainer;
      case StatusPesanan.siap:
        return colorScheme.primaryContainer;
      case StatusPesanan.diproses:
        return colorScheme.secondaryContainer;
      case StatusPesanan.menunggu:
        return colorScheme.surfaceContainerHighest;
    }
  }

  Color _warnaTeksStatus(ColorScheme colorScheme, StatusPesanan status) {
    switch (status) {
      case StatusPesanan.selesai:
        return colorScheme.onTertiaryContainer;
      case StatusPesanan.siap:
        return colorScheme.onPrimaryContainer;
      case StatusPesanan.diproses:
        return colorScheme.onSecondaryContainer;
      case StatusPesanan.menunggu:
        return colorScheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hub_outlined, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Kumo Mentai — Integrasi SI',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _sedangMemuat ? null : _muatDataTerintegrasi,
            tooltip: 'Muat Ulang Data Terintegrasi',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner ringkasan integrasi 3 endpoint
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Integrasi Multi-Endpoint & Proses Bisnis Dapur',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Menggabungkan /users (Pelanggan), /albums (Menu), dan /posts (Pesanan) melalui Future.wait berdasarkan userId & menuId.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Filter status proses untuk menguji tampilan data & empty state
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('Semua'),
                    selected: _filterStatus == null,
                    onSelected: (_) => setState(() => _filterStatus = null),
                  ),
                  const SizedBox(width: 8),
                  ...StatusPesanan.values.map((status) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(AturanProsesPesanan.label(status)),
                        selected: _filterStatus == status,
                        onSelected: (_) =>
                            setState(() => _filterStatus = status),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Area utama: membedakan Loading, Error, Kosong, dan Sukses
            Expanded(child: _bangunKontenHalaman(colorScheme, textTheme)),
          ],
        ),
      ),
    );
  }

  Widget _bangunKontenHalaman(ColorScheme colorScheme, TextTheme textTheme) {
    // 1. State Loading
    if (_sedangMemuat) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Menggabungkan data Pelanggan, Menu, dan Pesanan...',
              style: textTheme.titleSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Menjalankan 3 request REST API paralel dengan Future.wait',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    // 2. State Error + Tombol Coba Lagi
    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: 56,
                color: colorScheme.error,
              ),
              const SizedBox(height: 12),
              Text(
                'Gagal Memuat Data Integrasi',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.error,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _pesanError!,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _muatDataTerintegrasi,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. State Data Kosong (berbeda dari error)
    final daftarTampil = _pesananTersaring;
    if (daftarTampil.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 56,
              color: colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              'Tidak ada data pesanan pada kategori ini.',
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Request API berhasil, namun belum ada transaksi yang sesuai filter.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.outline,
              ),
              textAlign: TextAlign.center,
            ),
            if (_filterStatus != null) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => setState(() => _filterStatus = null),
                child: const Text('Tampilkan Semua Pesanan'),
              ),
            ],
          ],
        ),
      );
    }

    // 4. State Sukses — Menampilkan daftar terintegrasi
    return RefreshIndicator(
      onRefresh: _muatDataTerintegrasi,
      child: ListView.builder(
        itemCount: daftarTampil.length,
        itemBuilder: (context, index) {
          final item = daftarTampil[index];
          final sudahSelesai = item.status == StatusPesanan.selesai;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pesanan #${item.idPesanan} • ${item.namaPelanggan}',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Relasi: userId=${item.userId}, menuId=${item.menuId}',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.outline,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _warnaLatarStatus(colorScheme, item.status),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          AturanProsesPesanan.label(item.status),
                          style: textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: _warnaTeksStatus(colorScheme, item.status),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Menu: ${item.namaMenu} (${item.jumlahPorsi} porsi)',
                    style: textTheme.bodyMedium,
                  ),
                  Text(
                    'Varian: ${item.catatanPedas}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    'Pengantaran: ${item.alamatPelanggan}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Total Tagihan: Rp${item.totalHarga} (Rp${item.hargaSatuan}/porsi)',
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: sudahSelesai
                            ? null
                            : () => _lanjutkanStatusPesanan(item.idPesanan),
                        icon: Icon(
                          sudahSelesai
                              ? Icons.check_circle_outline
                              : Icons.arrow_forward,
                          size: 18,
                        ),
                        label: Text(
                          sudahSelesai
                              ? 'Pesanan Selesai'
                              : 'Proses Tahap Berikutnya',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}