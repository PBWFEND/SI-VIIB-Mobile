// Bantuan: Gemini — antarmuka integrasi data dan status proses bisnis Generasi Coffee (Loading, Sukses, Kosong, Error + Retry)
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'models/model_integrasi.dart';
import 'services/integrasi_coffee_service.dart';

void main() {
  runApp(const GenerasiCoffeeIntegrasiApp());
}

// Alias agar test/widget_test.dart bawaan Flutter tetap berjalan bersih
class MyApp extends GenerasiCoffeeIntegrasiApp {
  const MyApp({super.key});
}

class GenerasiCoffeeIntegrasiApp extends StatelessWidget {
  const GenerasiCoffeeIntegrasiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — Integrasi Proses Bisnis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const HalamanIntegrasiPesanan(),
    );
  }
}

class HalamanIntegrasiPesanan extends StatefulWidget {
  const HalamanIntegrasiPesanan({super.key});

  @override
  State<HalamanIntegrasiPesanan> createState() =>
      _HalamanIntegrasiPesananState();
}

class _HalamanIntegrasiPesananState extends State<HalamanIntegrasiPesanan> {
  bool _sedangMemuat = true;
  String? _pesanError;
  List<DataPesananTerintegrasi> _semuaPesanan = [];
  StatusPesanan? _filterStatus;

  @override
  void initState() {
    super.initState();
    _muatDataTerintegrasi();
  }

  Future<void> _muatDataTerintegrasi() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final List<DataPesananTerintegrasi> hasil =
          await IntegrasiCoffeeService.ambilPesananTerintegrasi();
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

  List<DataPesananTerintegrasi> get _pesananTersaring {
    if (_filterStatus == null) {
      return _semuaPesanan;
    }
    return _semuaPesanan
        .where((DataPesananTerintegrasi item) => item.status == _filterStatus)
        .toList();
  }

  void _ubahStatusProses(int idPesanan) {
    setState(() {
      final int indeks = _semuaPesanan.indexWhere(
        (DataPesananTerintegrasi item) => item.idPesanan == idPesanan,
      );
      if (indeks != -1) {
        final DataPesananTerintegrasi lama = _semuaPesanan[indeks];
        final StatusPesanan statusBaru =
            IntegrasiCoffeeService.prosesStatusBerikutnya(lama.status);
        _semuaPesanan[indeks] = lama.copyWith(status: statusBaru);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Pesanan #${lama.idPesanan} (${lama.namaPelanggan}) diperbarui: ${labelStatusPesanan(statusBaru)}',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee — Integrasi Data'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
        actions: [
          IconButton(
            tooltip: 'Muat Ulang Data Terintegrasi',
            onPressed: _sedangMemuat ? null : _muatDataTerintegrasi,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _bangunTampilanUtama(skemaWarna),
      ),
    );
  }

  Widget _bangunTampilanUtama(ColorScheme skemaWarna) {
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    // 1. STATE LOADING
    if (_sedangMemuat) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Menggabungkan data Pelanggan, Menu, & Pesanan...',
              style: gayaTeks.titleSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              'Memproses 3 endpoint secara paralel via Future.wait',
              style: gayaTeks.bodySmall?.copyWith(
                color: skemaWarna.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    // 2. STATE ERROR
    if (_pesanError != null) {
      return Center(
        child: Card(
          color: skemaWarna.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.cloud_off_rounded,
                  size: 52,
                  color: skemaWarna.onErrorContainer,
                ),
                const SizedBox(height: 12),
                Text(
                  'Integrasi Endpoint Gagal',
                  style: gayaTeks.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: skemaWarna.onErrorContainer,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _pesanError!,
                  textAlign: TextAlign.center,
                  style: gayaTeks.bodyMedium?.copyWith(
                    color: skemaWarna.onErrorContainer,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _muatDataTerintegrasi,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final List<DataPesananTerintegrasi> daftarTampil = _pesananTersaring;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Filter status proses bisnis
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: Text('Semua (${_semuaPesanan.length})'),
                selected: _filterStatus == null,
                onSelected: (_) => setState(() => _filterStatus = null),
              ),
              const SizedBox(width: 8),
              ...StatusPesanan.values.map((StatusPesanan status) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(labelStatusPesanan(status)),
                    selected: _filterStatus == status,
                    onSelected: (_) => setState(() => _filterStatus = status),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // 3. STATE DATA KOSONG (dibedakan dari state error)
        Expanded(
          child: daftarTampil.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox_outlined,
                        size: 56,
                        color: skemaWarna.outline,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Belum ada pesanan pada kategori status ini',
                        style: gayaTeks.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Pilih filter "Semua" atau muat ulang data terbaru.',
                        style: gayaTeks.bodySmall?.copyWith(
                          color: skemaWarna.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              // 4. STATE SUKSES: Daftar Data Terintegrasi
              : RefreshIndicator(
                  onRefresh: _muatDataTerintegrasi,
                  child: ListView.builder(
                    itemCount: daftarTampil.length,
                    itemBuilder: (context, index) {
                      final DataPesananTerintegrasi item = daftarTampil[index];
                      final bool isSiap =
                          item.status == StatusPesanan.siapDiambil;
                      final bool isDiracik =
                          item.status == StatusPesanan.diracik;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    backgroundColor:
                                        skemaWarna.primaryContainer,
                                    child: Text(
                                      '#${item.idPesanan}',
                                      style: gayaTeks.labelMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: skemaWarna.onPrimaryContainer,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${item.namaPelanggan} (${item.nomorMeja})',
                                          style: gayaTeks.titleSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${item.namaMenu} • ${item.hargaMenu}',
                                          style: gayaTeks.bodyMedium?.copyWith(
                                            color: skemaWarna.primary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Chip(
                                    label: Text(
                                      labelStatusPesanan(item.status),
                                      style: gayaTeks.labelSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: isSiap
                                            ? skemaWarna.onPrimaryContainer
                                            : isDiracik
                                            ? skemaWarna.onTertiaryContainer
                                            : skemaWarna.onSurfaceVariant,
                                      ),
                                    ),
                                    backgroundColor: isSiap
                                        ? skemaWarna.primaryContainer
                                        : isDiracik
                                        ? skemaWarna.tertiaryContainer
                                        : skemaWarna.surfaceContainerHighest,
                                    side: BorderSide.none,
                                  ),
                                ],
                              ),
                              const Divider(height: 18),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Catatan: ${item.catatanBarista}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: gayaTeks.bodySmall?.copyWith(
                                        color: skemaWarna.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton.icon(
                                    onPressed: () =>
                                        _ubahStatusProses(item.idPesanan),
                                    icon: const Icon(
                                      Icons.sync_alt_rounded,
                                      size: 16,
                                    ),
                                    label: const Text('Proses Status'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}