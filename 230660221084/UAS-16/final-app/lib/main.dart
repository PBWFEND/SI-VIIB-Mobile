// UAS Pertemuan 16 — Aplikasi Final Manajemen Pemesanan Dimsum Mentai (Kumo Mentai v1.0.0)
// Nama   : Aisyah Triwulandari
// NPM    : 230660221084
// Kelas  : SI-VIIB

import 'package:flutter/material.dart';
import 'models/pesanan_kumo.dart';
import 'services/pesanan_repository.dart';
import 'validators/pesanan_validator.dart';

void main() {
  runApp(const KumoMentaiFinalApp());
}

class KumoMentaiFinalApp extends StatefulWidget {
  const KumoMentaiFinalApp({super.key});

  @override
  State<KumoMentaiFinalApp> createState() => _KumoMentaiFinalAppState();
}

class _KumoMentaiFinalAppState extends State<KumoMentaiFinalApp> {
  final PesananRepository _repository = PesananRepository();

  @override
  void dispose() {
    _repository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumo Mentai — v1.0.0',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: HalamanDaftarPesananPage(repository: _repository),
    );
  }
}

class LencanaStatusPesanan extends StatelessWidget {
  const LencanaStatusPesanan({
    super.key,
    required this.status,
  });

  final StatusPesanan status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    late final Color warnaLatar;
    late final Color warnaTeks;
    late final IconData ikon;

    switch (status) {
      case StatusPesanan.menunggu:
        warnaLatar = colorScheme.secondaryContainer;
        warnaTeks = colorScheme.onSecondaryContainer;
        ikon = Icons.schedule;
        break;
      case StatusPesanan.diproses:
        warnaLatar = colorScheme.primaryContainer;
        warnaTeks = colorScheme.onPrimaryContainer;
        ikon = Icons.local_fire_department_outlined;
        break;
      case StatusPesanan.diantar:
        warnaLatar = colorScheme.tertiaryContainer;
        warnaTeks = colorScheme.onTertiaryContainer;
        ikon = Icons.delivery_dining_outlined;
        break;
      case StatusPesanan.selesai:
        warnaLatar = colorScheme.surfaceContainerHighest;
        warnaTeks = colorScheme.onSurface;
        ikon = Icons.check_circle_outline;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: warnaLatar,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 16, color: warnaTeks),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: textTheme.labelMedium?.copyWith(
              color: warnaTeks,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Halaman 1: Daftar Pesanan dengan Pencarian Real-Time, Filter Status, & LayoutBuilder.
class HalamanDaftarPesananPage extends StatefulWidget {
  const HalamanDaftarPesananPage({
    super.key,
    required this.repository,
  });

  final PesananRepository repository;

  @override
  State<HalamanDaftarPesananPage> createState() =>
      _HalamanDaftarPesananPageState();
}

class _HalamanDaftarPesananPageState extends State<HalamanDaftarPesananPage> {
  final TextEditingController _pencarianController = TextEditingController();

  @override
  void dispose() {
    _pencarianController.dispose();
    super.dispose();
  }

  Future<void> _bukaFormPesanan(BuildContext context) async {
    final PesananKumo? pesananBaru =
        await Navigator.of(context).push<PesananKumo>(
      MaterialPageRoute(
        builder: (_) => HalamanFormPesananPage(repository: widget.repository),
      ),
    );

    if (pesananBaru != null && context.mounted) {
      _pencarianController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pesanan ${pesananBaru.id} (${pesananBaru.namaPemesan}) berhasil disimpan.',
          ),
        ),
      );
    }
  }

  void _bukaDetailPesanan(BuildContext context, String idPesanan) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HalamanDetailPesananPage(
          repository: widget.repository,
          pesananId: idPesanan,
        ),
      ),
    );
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
            Icon(Icons.ramen_dining, color: colorScheme.primary),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'Kumo Mentai — Pesanan',
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('button_simulasi_error_daftar'),
            tooltip: 'Simulasi keadaan gagal koneksi',
            onPressed: widget.repository.simulasikanGangguanKoneksi,
            icon: const Icon(Icons.wifi_off_outlined),
          ),
          IconButton(
            key: const Key('button_muat_ulang_daftar'),
            tooltip: 'Muat ulang daftar pesanan',
            onPressed: widget.repository.muatUlangData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: widget.repository,
        builder: (context, _) {
          if (widget.repository.sedangMemuat) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 12),
                  Text(
                    'Memuat data pesanan Kumo Mentai...',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          if (widget.repository.pesanError != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Card(
                    color: colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.cloud_off_outlined,
                            size: 44,
                            color: colorScheme.onErrorContainer,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Gagal Memuat Data Pesanan',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onErrorContainer,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.repository.pesanError!,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onErrorContainer,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            key: const Key('button_coba_lagi_daftar'),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(160, 48),
                            ),
                            onPressed: widget.repository.muatUlangData,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final duaKolom = constraints.maxWidth >= 720;
              final panelKontrol = _bangunPanelPencarianDanFilter(context);
              final kontenDaftar = _bangunKontenDaftarPesanan(context);

              if (!duaKolom) {
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    panelKontrol,
                    const SizedBox(height: 16),
                    kontenDaftar,
                    const SizedBox(height: 72),
                  ],
                );
              }

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 320,
                      child: SingleChildScrollView(child: panelKontrol),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 72),
                          child: kontenDaftar,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('fab_buat_pesanan'),
        onPressed: () => _bukaFormPesanan(context),
        icon: const Icon(Icons.add),
        label: const Text('Buat Pesanan'),
      ),
    );
  }

  Widget _bangunPanelPencarianDanFilter(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pencarian & Filter Dapur',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Total pesanan aktif: ${widget.repository.semuaPesanan.length} transaksi',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('field_cari_pesanan'),
              controller: _pencarianController,
              decoration: InputDecoration(
                labelText: 'Cari nama, kode KM, atau menu',
                hintText: 'Contoh: Nabila atau KM-102',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: widget.repository.kataKunciCari.isNotEmpty
                    ? IconButton(
                        key: const Key('button_hapus_pencarian'),
                        tooltip: 'Hapus kata kunci pencarian',
                        onPressed: () {
                          _pencarianController.clear();
                          widget.repository.aturKataKunciCari('');
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
              ),
              onChanged: widget.repository.aturKataKunciCari,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilterChip(
                  key: const Key('filter_semua'),
                  label: Text('Semua (${widget.repository.semuaPesanan.length})'),
                  selected: widget.repository.filterStatus == null,
                  onSelected: (_) => widget.repository.aturFilterStatus(null),
                ),
                ...StatusPesanan.values.map((status) {
                  final jumlah = widget.repository.hitungJumlahStatus(status);
                  return FilterChip(
                    key: Key('filter_${status.name}'),
                    label: Text('${status.label} ($jumlah)'),
                    selected: widget.repository.filterStatus == status,
                    onSelected: (_) => widget.repository.aturFilterStatus(status),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bangunKontenDaftarPesanan(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final daftar = widget.repository.daftarTersaring;

    if (daftar.isEmpty) {
      final adaFilterAtauCari = widget.repository.filterStatus != null ||
          widget.repository.kataKunciCari.trim().isNotEmpty;

      return Container(
        key: const Key('state_daftar_kosong'),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 48,
              color: colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              adaFilterAtauCari
                  ? 'Tidak ada pesanan yang cocok dengan pencarian atau filter'
                  : 'Belum ada pesanan masuk',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              adaFilterAtauCari
                  ? 'Atur ulang pencarian dan filter status untuk menampilkan seluruh pesanan.'
                  : 'Tekan tombol Buat Pesanan untuk mencatat pesanan pelanggan baru.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              key: const Key('button_pulihkan_kosong'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(190, 48),
              ),
              onPressed: adaFilterAtauCari
                  ? () {
                      _pencarianController.clear();
                      widget.repository.resetFilterDanPencarian();
                    }
                  : () => _bukaFormPesanan(context),
              icon: Icon(adaFilterAtauCari ? Icons.filter_alt_off : Icons.add),
              label: Text(
                adaFilterAtauCari
                    ? 'Tampilkan Semua Pesanan'
                    : 'Buat Pesanan Pertama',
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: daftar.map((pesanan) {
        return Card(
          key: ValueKey('card_pesanan_${pesanan.id}'),
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _bukaDetailPesanan(context, pesanan.id),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${pesanan.id} • ${pesanan.namaPemesan}',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      LencanaStatusPesanan(status: pesanan.status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${pesanan.varianMenu} (${pesanan.jumlahPorsi} porsi)',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Total: ${pesanan.totalHargaFormatted} • ${pesanan.waktuPesan}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      key: ValueKey('button_detail_${pesanan.id}'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(140, 48),
                      ),
                      onPressed: () => _bukaDetailPesanan(context, pesanan.id),
                      icon: const Icon(Icons.visibility_outlined, size: 18),
                      label: const Text('Lihat Detail'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Halaman 2: Detail Pesanan & Pembaruan Status dengan Dialog Konfirmasi Status Selesai.
class HalamanDetailPesananPage extends StatelessWidget {
  const HalamanDetailPesananPage({
    super.key,
    required this.repository,
    required this.pesananId,
  });

  final PesananRepository repository;
  final String pesananId;

  Future<void> _prosesPerubahanStatus(
    BuildContext context,
    PesananKumo pesanan,
    StatusPesanan statusTujuan,
  ) async {
    if (statusTujuan == StatusPesanan.selesai) {
      final konfirmasi = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Konfirmasi Pesanan Selesai'),
          content: Text(
            'Apakah pesanan ${pesanan.id} atas nama ${pesanan.namaPemesan} sudah diterima pelanggan dan transaksi dinyatakan selesai?',
          ),
          actions: [
            TextButton(
              key: const Key('button_batal_konfirmasi_selesai'),
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              key: const Key('button_ya_konfirmasi_selesai'),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Ya, Tandai Selesai'),
            ),
          ],
        ),
      );

      if (konfirmasi != true || !context.mounted) return;
    }

    repository.ubahStatusPesanan(pesanan.id, statusTujuan);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status ${pesanan.id} diperbarui menjadi "${statusTujuan.label}".',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Text(
          'Detail Pesanan $pesananId',
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: repository,
        builder: (context, _) {
          final pesanan = repository.cariById(pesananId);
          if (pesanan == null) {
            return Center(
              child: Text(
                'Data pesanan $pesananId tidak ditemukan.',
                style: textTheme.bodyLarge,
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final duaKolom = constraints.maxWidth >= 720;
              final kartuInfo = _bangunKartuInformasi(context, pesanan);
              final kartuAksiStatus = _bangunKartuUbahStatus(context, pesanan);

              if (!duaKolom) {
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    kartuInfo,
                    const SizedBox(height: 16),
                    kartuAksiStatus,
                  ],
                );
              }

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: SingleChildScrollView(child: kartuInfo),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(child: kartuAksiStatus),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _bangunKartuInformasi(BuildContext context, PesananKumo pesanan) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    pesanan.namaPemesan,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                LencanaStatusPesanan(status: pesanan.status),
              ],
            ),
            const Divider(height: 24),
            _barisDetail(context, 'Kode Pesanan', pesanan.id),
            _barisDetail(context, 'Nomor WhatsApp', pesanan.nomorWhatsApp),
            _barisDetail(context, 'Menu Dipesan', pesanan.varianMenu),
            _barisDetail(context, 'Jumlah Porsi', '${pesanan.jumlahPorsi} porsi'),
            _barisDetail(context, 'Total Tagihan', pesanan.totalHargaFormatted),
            _barisDetail(context, 'Alamat Pengantaran', pesanan.alamatAntar),
            _barisDetail(
              context,
              'Lampiran Bukti Pembayaran',
              pesanan.lampiranBuktiBayar,
            ),
            _barisDetail(context, 'Catatan Pelanggan', pesanan.catatan),
          ],
        ),
      ),
    );
  }

  Widget _barisDetail(BuildContext context, String label, String nilai) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            nilai,
            style: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bangunKartuUbahStatus(BuildContext context, PesananKumo pesanan) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Perbarui Status Pesanan',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              pesanan.status.deskripsi,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 14),
            ...StatusPesanan.values.map((statusOpsi) {
              final sedangAktif = pesanan.status == statusOpsi;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: FilledButton.tonalIcon(
                  key: Key('button_status_${statusOpsi.name}'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: sedangAktif
                      ? null
                      : () => _prosesPerubahanStatus(
                            context,
                            pesanan,
                            statusOpsi,
                          ),
                  icon: Icon(
                    sedangAktif ? Icons.check_circle : Icons.sync_alt,
                  ),
                  label: Text(
                    sedangAktif
                        ? 'Aktif: ${statusOpsi.label}'
                        : 'Ubah ke ${statusOpsi.label}',
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _OpsiBuktiBayar {
  const _OpsiBuktiBayar({
    required this.label,
    required this.namaFile,
    required this.ukuranBytes,
  });

  final String label;
  final String namaFile;
  final int ukuranBytes;
}

/// Halaman 3: Form Tambah Pesanan Terintegrasi dengan Validasi Berlapis & Bukti Bayar.
class HalamanFormPesananPage extends StatefulWidget {
  const HalamanFormPesananPage({
    super.key,
    required this.repository,
  });

  final PesananRepository repository;

  @override
  State<HalamanFormPesananPage> createState() => _HalamanFormPesananPageState();
}

class _HalamanFormPesananPageState extends State<HalamanFormPesananPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _waController = TextEditingController();
  final _porsiController = TextEditingController(text: '2');
  final _alamatController = TextEditingController();
  final _catatanController = TextEditingController();

  static const List<_OpsiBuktiBayar> _opsiBuktiBayar = [
    _OpsiBuktiBayar(
      label: 'Galeri: bukti_qris_pelanggan.jpg (430 KB)',
      namaFile: 'bukti_qris_pelanggan.jpg',
      ukuranBytes: 430 * 1024,
    ),
    _OpsiBuktiBayar(
      label: 'Kamera: struk_transfer_bank.png (580 KB)',
      namaFile: 'struk_transfer_bank.png',
      ukuranBytes: 580 * 1024,
    ),
    _OpsiBuktiBayar(
      label: 'Tidak Valid: file_dokumen.pdf (1.2 MB)',
      namaFile: 'file_dokumen.pdf',
      ukuranBytes: 1200 * 1024,
    ),
  ];

  String _varianDipilih = PesananRepository.katalogMenu.keys.first;
  _OpsiBuktiBayar _buktiDipilih = _opsiBuktiBayar.first;
  String? _errorBuktiBayar;
  bool _sedangMenyimpan = false;

  @override
  void dispose() {
    _namaController.dispose();
    _waController.dispose();
    _porsiController.dispose();
    _alamatController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _simpanPesanan() async {
    if (_sedangMenyimpan) return;

    final validasiForm = _formKey.currentState?.validate() ?? false;
    final errorLampiran = PesananValidator.validasiLampiranFoto(
      namaFile: _buktiDipilih.namaFile,
      ukuranBytes: _buktiDipilih.ukuranBytes,
    );

    setState(() {
      _errorBuktiBayar = errorLampiran;
    });

    if (!validasiForm || errorLampiran != null) return;

    setState(() {
      _sedangMenyimpan = true;
    });

    final pesananBaru = await widget.repository.tambahPesanan(
      namaPemesan: _namaController.text,
      nomorWhatsApp: _waController.text,
      varianMenu: _varianDipilih,
      jumlahPorsi: int.parse(_porsiController.text.trim()),
      alamatAntar: _alamatController.text,
      lampiranBuktiBayar: _buktiDipilih.label,
      catatan: _catatanController.text,
    );

    if (!mounted) return;
    Navigator.of(context).pop(pesananBaru);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        title: Text(
          'Buat Pesanan Baru',
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final layarLebar = constraints.maxWidth >= 720;

          final fieldNama = TextFormField(
            key: const Key('form_nama_pemesan'),
            controller: _namaController,
            decoration: const InputDecoration(
              labelText: 'Nama Pemesan',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
            ),
            validator: PesananValidator.validasiNamaPemesan,
          );

          final fieldWa = TextFormField(
            key: const Key('form_nomor_wa'),
            controller: _waController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Nomor WhatsApp',
              hintText: 'Contoh: 081234567890',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.phone_android_outlined),
            ),
            validator: PesananValidator.validasiNomorWhatsApp,
          );

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (layarLebar)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: fieldNama),
                          const SizedBox(width: 12),
                          Expanded(child: fieldWa),
                        ],
                      )
                    else ...[
                      fieldNama,
                      const SizedBox(height: 12),
                      fieldWa,
                    ],
                    const SizedBox(height: 16),
                    Text(
                      'Pilih Varian Dimsum Mentai',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: PesananRepository.katalogMenu.entries.map((entry) {
                        return ChoiceChip(
                          label: Text('${entry.key} — Rp${entry.value}'),
                          selected: _varianDipilih == entry.key,
                          onSelected: _sedangMenyimpan
                              ? null
                              : (dipilih) {
                                  if (dipilih) {
                                    setState(() {
                                      _varianDipilih = entry.key;
                                    });
                                  }
                                },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const Key('form_jumlah_porsi'),
                      controller: _porsiController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Jumlah Porsi (1–50)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.ramen_dining_outlined),
                      ),
                      validator: PesananValidator.validasiJumlahPorsi,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const Key('form_alamat_antar'),
                      controller: _alamatController,
                      decoration: const InputDecoration(
                        labelText: 'Alamat Pengantaran / Patokan',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                      validator: PesananValidator.validasiAlamatAntar,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Lampiran Bukti Pembayaran (Kamera / Galeri)',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _opsiBuktiBayar.map((opsi) {
                        return ChoiceChip(
                          label: Text(opsi.label),
                          selected: _buktiDipilih == opsi,
                          onSelected: _sedangMenyimpan
                              ? null
                              : (dipilih) {
                                  if (dipilih) {
                                    setState(() {
                                      _buktiDipilih = opsi;
                                      _errorBuktiBayar =
                                          PesananValidator.validasiLampiranFoto(
                                        namaFile: opsi.namaFile,
                                        ukuranBytes: opsi.ukuranBytes,
                                      );
                                    });
                                  }
                                },
                        );
                      }).toList(),
                    ),
                    if (_errorBuktiBayar != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        _errorBuktiBayar!,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const Key('form_catatan'),
                      controller: _catatanController,
                      decoration: const InputDecoration(
                        labelText: 'Catatan Tambahan untuk Dapur',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.notes_outlined),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      key: const Key('button_submit_form_pesanan'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: _sedangMenyimpan ? null : _simpanPesanan,
                      icon: _sedangMenyimpan
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check_circle_outline),
                      label: Text(
                        _sedangMenyimpan
                            ? 'Menyimpan Pesanan...'
                            : 'Simpan & Tampilkan di Daftar',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}