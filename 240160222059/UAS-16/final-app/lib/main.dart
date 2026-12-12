// Bantuan: Gemini — aplikasi final Generasi Coffee Mobile v1.0.0 (UAS Pertemuan 16)
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'models/pesanan_coffee.dart';
import 'services/pesanan_repository.dart';

void main() {
  runApp(const GenerasiCoffeeFinalApp());
}

// Alias kompatibilitas pengujian
class MyApp extends GenerasiCoffeeFinalApp {
  const MyApp({super.key});
}

class GenerasiCoffeeFinalApp extends StatelessWidget {
  const GenerasiCoffeeFinalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee Mobile (v1.0.0)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: HalamanUtamaAntrean(repository: PesananRepository()),
    );
  }
}

class HalamanUtamaAntrean extends StatefulWidget {
  const HalamanUtamaAntrean({super.key, required this.repository});

  final PesananRepository repository;

  @override
  State<HalamanUtamaAntrean> createState() => _HalamanUtamaAntreanState();
}

class _HalamanUtamaAntreanState extends State<HalamanUtamaAntrean> {
  StatusPesananCoffee? _filterStatus;

  List<PesananCoffee> get _pesananTersaring {
    final List<PesananCoffee> semua = widget.repository.semuaPesanan;
    if (_filterStatus == null) return semua;
    return semua
        .where((PesananCoffee item) => item.status == _filterStatus)
        .toList();
  }

  Future<void> _bukaHalamanTambah() async {
    final PesananCoffee? hasil = await Navigator.of(context).push<PesananCoffee>(
      MaterialPageRoute<PesananCoffee>(
        builder: (BuildContext context) =>
            HalamanFormPesanan(repository: widget.repository),
      ),
    );

    if (!mounted || hasil == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan ${hasil.id} (${hasil.namaPelanggan}) ditambahkan ke antrean.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _bukaHalamanDetail(String idPesanan) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => HalamanDetailPesanan(
          repository: widget.repository,
          idPesanan: idPesanan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: widget.repository,
      builder: (BuildContext context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Generasi Coffee • Antrean'),
            backgroundColor: skemaWarna.primaryContainer,
            foregroundColor: skemaWarna.onPrimaryContainer,
            actions: [
              IconButton(
                tooltip: 'Simulasikan Gangguan Koneksi',
                icon: const Icon(Icons.wifi_off_rounded),
                onPressed: () =>
                    widget.repository.muatUlangData(simulasikanGagal: true),
              ),
              IconButton(
                tooltip: 'Muat Ulang Data Antrean',
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () => widget.repository.muatUlangData(),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            key: const Key('fab_tambah_pesanan'),
            onPressed: _bukaHalamanTambah,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Pesanan Baru'),
          ),
          body: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool duaKolom = constraints.maxWidth >= 720;
              final Widget panelRingkasanFilter =
                  _bangunPanelFilter(skemaWarna, gayaTeks);
              final Widget areaDaftar = _bangunAreaDaftar(skemaWarna, gayaTeks);

              if (!duaKolom) {
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                  children: [
                    panelRingkasanFilter,
                    const SizedBox(height: 16),
                    areaDaftar,
                  ],
                );
              }

              return Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 300, child: panelRingkasanFilter),
                    const SizedBox(width: 20),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 72),
                        child: areaDaftar,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _bangunPanelFilter(ColorScheme skemaWarna, TextTheme gayaTeks) {
    final int totalSemua = widget.repository.semuaPesanan.length;
    final int totalMenunggu = widget.repository.semuaPesanan
        .where((e) => e.status == StatusPesananCoffee.menunggu)
        .length;
    final int totalLunas = widget.repository.semuaPesanan
        .where((e) => e.buktiBayarTerlampir)
        .length;

    return Card(
      color: skemaWarna.secondaryContainer,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ringkasan Operasional',
              style: gayaTeks.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: skemaWarna.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Total antrean: $totalSemua • Menunggu: $totalMenunggu • Lunas QRIS: $totalLunas',
              style: gayaTeks.bodySmall?.copyWith(
                color: skemaWarna.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Filter Status:',
              style: gayaTeks.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: skemaWarna.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Semua'),
                  selected: _filterStatus == null,
                  onSelected: (_) => setState(() => _filterStatus = null),
                ),
                ...StatusPesananCoffee.values.map((StatusPesananCoffee status) {
                  return ChoiceChip(
                    label: Text(status.label),
                    selected: _filterStatus == status,
                    onSelected: (_) => setState(() => _filterStatus = status),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bangunAreaDaftar(ColorScheme skemaWarna, TextTheme gayaTeks) {
    if (widget.repository.sedangMemuat) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text('Memuat data antrean pesanan...'),
            ],
          ),
        ),
      );
    }

    if (widget.repository.pesanGagal != null) {
      return Card(
        color: skemaWarna.errorContainer,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: 40,
                color: skemaWarna.onErrorContainer,
              ),
              const SizedBox(height: 8),
              Text(
                widget.repository.pesanGagal!,
                textAlign: TextAlign.center,
                style: gayaTeks.bodyMedium?.copyWith(
                  color: skemaWarna.onErrorContainer,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(140, 48),
                ),
                onPressed: () => widget.repository.muatUlangData(),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    final List<PesananCoffee> daftar = _pesananTersaring;
    if (daftar.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Icon(Icons.inbox_outlined, size: 44, color: skemaWarna.outline),
              const SizedBox(height: 10),
              Text(
                _filterStatus == null
                    ? 'Belum ada pesanan masuk hari ini.'
                    : 'Tidak ada pesanan dengan status "${_filterStatus!.label}".',
                textAlign: TextAlign.center,
                style: gayaTeks.titleSmall,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(160, 48),
                ),
                onPressed: _filterStatus == null
                    ? _bukaHalamanTambah
                    : () => setState(() => _filterStatus = null),
                icon: Icon(
                  _filterStatus == null
                      ? Icons.add_rounded
                      : Icons.filter_alt_off_rounded,
                ),
                label: Text(
                  _filterStatus == null ? 'Buat Pesanan' : 'Reset Filter',
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: daftar.map((PesananCoffee item) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _bukaHalamanDetail(item.id),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: skemaWarna.primaryContainer,
                    foregroundColor: skemaWarna.onPrimaryContainer,
                    child: Icon(item.status.ikon),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.id} • ${item.namaPelanggan}',
                          style: gayaTeks.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${item.jumlahCup}x ${item.menuKopi} (${item.nomorMeja})',
                          style: gayaTeks.bodySmall,
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            Chip(
                              visualDensity: VisualDensity.compact,
                              label: Text(
                                item.status.label,
                                style: gayaTeks.labelSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Chip(
                              visualDensity: VisualDensity.compact,
                              avatar: Icon(
                                item.buktiBayarTerlampir
                                    ? Icons.verified_rounded
                                    : Icons.pending_actions_rounded,
                                size: 15,
                              ),
                              label: Text(
                                item.buktiBayarTerlampir
                                    ? 'Bukti QRIS Valid'
                                    : 'Belum Bayar',
                                style: gayaTeks.labelSmall,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Halaman Detail Pesanan (Responsif + Konfirmasi Hapus + Verifikasi Bukti Bayar)
class HalamanDetailPesanan extends StatelessWidget {
  const HalamanDetailPesanan({
    super.key,
    required this.repository,
    required this.idPesanan,
  });

  final PesananRepository repository;
  final String idPesanan;

  Future<void> _konfirmasiHapus(
    BuildContext context,
    PesananCoffee pesanan,
  ) async {
    final bool? setuju = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Pesanan?'),
          content: Text(
            'Pesanan ${pesanan.id} atas nama ${pesanan.namaPelanggan} akan dihapus dari daftar antrean.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Ya, Hapus'),
            ),
          ],
        );
      },
    );

    if (setuju == true && context.mounted) {
      repository.hapusPesanan(pesanan.id);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: repository,
      builder: (BuildContext context, _) {
        final PesananCoffee? pesanan = repository.cariById(idPesanan);

        return Scaffold(
          appBar: AppBar(
            title: Text('Detail Pesanan $idPesanan'),
            backgroundColor: skemaWarna.primaryContainer,
            foregroundColor: skemaWarna.onPrimaryContainer,
          ),
          body: pesanan == null
              ? const Center(
                  child: Text('Data pesanan tidak ditemukan atau sudah dihapus.'),
                )
              : LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final bool layarLebar = constraints.maxWidth >= 720;
                    final Widget kartuInfo =
                        _bangunKartuInfo(pesanan, skemaWarna, gayaTeks);
                    final Widget kartuAksi =
                        _bangunKartuAksi(context, pesanan, gayaTeks);

                    if (!layarLebar) {
                      return ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          kartuInfo,
                          const SizedBox(height: 16),
                          kartuAksi,
                        ],
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: kartuInfo),
                          const SizedBox(width: 20),
                          Expanded(flex: 2, child: kartuAksi),
                        ],
                      ),
                    );
                  },
                ),
        );
      },
    );
  }

  Widget _bangunKartuInfo(
    PesananCoffee pesanan,
    ColorScheme skemaWarna,
    TextTheme gayaTeks,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  pesanan.id,
                  style: gayaTeks.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: skemaWarna.primary,
                  ),
                ),
                Chip(
                  avatar: Icon(pesanan.status.ikon, size: 18),
                  label: Text(pesanan.status.label),
                ),
              ],
            ),
            const Divider(height: 24),
            Text('Pelanggan: ${pesanan.namaPelanggan}', style: gayaTeks.bodyLarge),
            const SizedBox(height: 6),
            Text('Lokasi: ${pesanan.nomorMeja}', style: gayaTeks.bodyMedium),
            const SizedBox(height: 6),
            Text(
              'Menu: ${pesanan.jumlahCup}x ${pesanan.menuKopi}',
              style: gayaTeks.bodyMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'Catatan Barista: ${pesanan.catatanBarista}',
              style: gayaTeks.bodySmall?.copyWith(
                color: skemaWarna.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Status Pembayaran: ${pesanan.buktiBayarTerlampir ? "Bukti QRIS Terverifikasi" : "Menunggu Lampiran Bukti QRIS"}',
              style: gayaTeks.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: pesanan.buktiBayarTerlampir
                    ? skemaWarna.primary
                    : skemaWarna.error,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bangunKartuAksi(
    BuildContext context,
    PesananCoffee pesanan,
    TextTheme gayaTeks,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Perbarui Status Racikan',
              style: gayaTeks.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...StatusPesananCoffee.values.map((StatusPesananCoffee status) {
              final bool aktif = pesanan.status == status;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: aktif
                      ? null
                      : () {
                          repository.ubahStatusPesanan(pesanan.id, status);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Status ${pesanan.id} diubah menjadi "${status.label}".',
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                  icon: Icon(status.ikon),
                  label: Text('Tandai ${status.label}'),
                ),
              );
            }),
            if (!pesanan.buktiBayarTerlampir) ...[
              const SizedBox(height: 4),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () {
                  repository.tandaiBuktiBayarTerlampir(pesanan.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Bukti pembayaran QRIS berhasil diverifikasi.'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                icon: const Icon(Icons.qr_code_scanner_rounded),
                label: const Text('Verifikasi Bukti QRIS'),
              ),
            ],
            const Divider(height: 20),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: () => _konfirmasiHapus(context, pesanan),
              icon: const Icon(Icons.delete_outline_rounded),
              label: const Text('Hapus Pesanan'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Halaman Form Tambah Pesanan Baru
class HalamanFormPesanan extends StatefulWidget {
  const HalamanFormPesanan({super.key, required this.repository});

  final PesananRepository repository;

  @override
  State<HalamanFormPesanan> createState() => _HalamanFormPesananState();
}

class _HalamanFormPesananState extends State<HalamanFormPesanan> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _mejaController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController(
    text: '1',
  );
  final TextEditingController _catatanController = TextEditingController();

  String _menuTerpilih = 'Kopi Susu Gula Aren Generasi';
  bool _buktiBayarTerlampir = true;
  bool _sedangMenyimpan = false;

  @override
  void dispose() {
    _namaController.dispose();
    _mejaController.dispose();
    _jumlahController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _simpanForm() async {
    if (_sedangMenyimpan) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _sedangMenyimpan = true);

    final PesananCoffee pesananBaru = await widget.repository.tambahPesanan(
      namaPelanggan: _namaController.text,
      nomorMeja: _mejaController.text,
      menuKopi: _menuTerpilih,
      jumlahCup: int.parse(_jumlahController.text.trim()),
      catatanBarista: _catatanController.text,
      buktiBayarTerlampir: _buktiBayarTerlampir,
    );

    if (!mounted) return;
    Navigator.of(context).pop<PesananCoffee>(pesananBaru);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pesanan Baru'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              key: const Key('input_nama_pelanggan'),
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pelanggan',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) {
                final String teks = (value ?? '').trim();
                if (teks.isEmpty) return 'Nama pelanggan wajib diisi.';
                if (teks.length < 3) return 'Nama minimal 3 karakter.';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('input_nomor_meja'),
              controller: _mejaController,
              decoration: const InputDecoration(
                labelText: 'Nomor Meja / Take Away',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) {
                if ((value ?? '').trim().isEmpty) {
                  return 'Nomor meja wajib diisi.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _menuTerpilih,
              decoration: const InputDecoration(
                labelText: 'Menu Pilihan',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Kopi Susu Gula Aren Generasi',
                  child: Text('Kopi Susu Gula Aren Generasi'),
                ),
                DropdownMenuItem(
                  value: 'Americano Arabica Gayo',
                  child: Text('Americano Arabica Gayo'),
                ),
                DropdownMenuItem(
                  value: 'Caramel Macchiato',
                  child: Text('Caramel Macchiato'),
                ),
              ],
              onChanged: (String? nilai) {
                if (nilai != null) setState(() => _menuTerpilih = nilai);
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('input_jumlah_cup'),
              controller: _jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Cup (1-20)',
                border: OutlineInputBorder(),
              ),
              validator: (String? value) {
                final int? jumlah = int.tryParse((value ?? '').trim());
                if (jumlah == null || jumlah < 1 || jumlah > 20) {
                  return 'Jumlah harus antara 1 hingga 20 cup.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _catatanController,
              decoration: const InputDecoration(
                labelText: 'Catatan Barista (Opsional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Lampirkan Verifikasi Bukti QRIS'),
              subtitle: const Text(
                'Tandai apabila bukti pembayaran pelanggan sudah diperiksa',
              ),
              value: _buktiBayarTerlampir,
              onChanged: (bool nilai) {
                setState(() => _buktiBayarTerlampir = nilai);
              },
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('tombol_simpan_pesanan'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: _sedangMenyimpan ? null : _simpanForm,
              icon: const Icon(Icons.check_rounded),
              label: Text(
                _sedangMenyimpan ? 'Menyimpan...' : 'Simpan ke Antrean',
              ),
            ),
          ],
        ),
      ),
    );
  }
}