
import 'package:flutter/material.dart';

import 'data_pengajuan.dart';
import 'form_interaksi.dart';
import 'service_api.dart';

const Color merahAkademik = Color(0xFFB21F32);
const Color merahGelap = Color(0xFF821526);
const Color latarFasKampus = Color(0xFFF7F7F9);
const Color teksUtama = Color(0xFF242936);
const Color teksSekunder = Color(0xFF777D89);

class HalamanCrudLokal extends StatefulWidget {
  const HalamanCrudLokal({super.key});

  @override
  State<HalamanCrudLokal> createState() => _HalamanCrudLokalState();
}

class _HalamanCrudLokalState extends State<HalamanCrudLokal> {
  final PengajuanService _service = PengajuanService();

  final List<Map<String, String>> _daftarFasilitas = [
    {
      'nama': 'Aula Kampus',
      'lokasi': 'Gedung Utama',
    },
    {
      'nama': 'Ruang Kelas',
      'lokasi': 'Gedung Perkuliahan',
    },
    {
      'nama': 'Laboratorium',
      'lokasi': 'Gedung Laboratorium',
    },
    {
      'nama': 'Proyektor',
      'lokasi': 'Perlengkapan Kampus',
    },
    {
      'nama': 'Sound System',
      'lokasi': 'Perlengkapan Kampus',
    },
    {
      'nama': 'Mikrofon',
      'lokasi': 'Perlengkapan Kampus',
    },
    {
      'nama': 'Meja',
      'lokasi': 'Perlengkapan Kampus',
    },
    {
      'nama': 'Kursi',
      'lokasi': 'Perlengkapan Kampus',
    },
  ];

  List<DataPengajuan> _daftarPengajuan = [];

  bool _sedangMemuat = true;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _muatPengajuan();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  // GET: Mengambil daftar pengajuan dari server.
  Future<void> _muatPengajuan() async {
    if (!mounted) return;

    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await _service.ambilDaftarPengajuan();

      if (!mounted) return;

      setState(() {
        _daftarPengajuan = hasil;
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

  // Membuka formulir dan menyimpan pengajuan melalui POST.
  Future<void> _tambahPengajuan() async {
    final hasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => FormInteraksi(
          daftarFasilitas: _daftarFasilitas,
          onSimpan: (pengajuan) async {
            await _service.kirimPengajuan(pengajuan);
          },
        ),
      ),
    );

    if (!mounted) return;

    if (hasil == true) {
      await _muatPengajuan();
      if (!mounted) return;

      _tampilkanPesan(
        'Pengajuan berhasil disimpan.',
        warna: Colors.green,
      );
    }
  }

  // PATCH: Mengubah status pengajuan.
  Future<void> _ubahStatus(
    DataPengajuan pengajuan,
    String statusBaru,
  ) async {
    try {
      await _service.ubahStatusPengajuan(
        pengajuan.id,
        statusBaru,
      );

      await _muatPengajuan();

      if (!mounted) return;

      _tampilkanPesan(
        'Status pengajuan berhasil diperbarui.',
        warna: Colors.green,
      );
    } catch (e) {
      if (!mounted) return;

      _tampilkanPesan(
        'Gagal mengubah status: ${e.toString().replaceFirst('Exception: ', '')}',
        warna: Colors.red,
      );
    }
  }

  // DELETE: Menghapus pengajuan dari server.
  Future<void> _hapusPengajuan(DataPengajuan pengajuan) async {
    try {
      await _service.hapusPengajuan(pengajuan.id);

      await _muatPengajuan();

      if (!mounted) return;

      _tampilkanPesan(
        'Pengajuan berhasil dihapus.',
        warna: Colors.green,
      );
    } catch (e) {
      if (!mounted) return;

      _tampilkanPesan(
        'Gagal menghapus pengajuan: ${e.toString().replaceFirst('Exception: ', '')}',
        warna: Colors.red,
      );
    }
  }

  Future<void> _konfirmasiHapus(DataPengajuan pengajuan) async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Pengajuan?'),
          content: Text(
            'Apakah Anda yakin ingin menghapus pengajuan '
            '${pengajuan.namaFasilitas}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: merahAkademik,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (setuju == true) {
      await _hapusPengajuan(pengajuan);
    }
  }

  
Future<void> _pilihStatus(DataPengajuan pengajuan) async {
  final status = await showDialog<String>(
    context: context,
    builder: (dialogContext) {
      String statusTerpilih = pengajuan.status;

      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Ubah Status Pengajuan'),
            content: RadioGroup<String>(
              groupValue: statusTerpilih,
              onChanged: (value) {
                if (value != null) {
                  setDialogState(() {
                    statusTerpilih = value;
                  });
                }
              },
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<String>(
                    title: Text('Menunggu'),
                    value: 'Menunggu',
                  ),
                  RadioListTile<String>(
                    title: Text('Disetujui'),
                    value: 'Disetujui',
                  ),
                  RadioListTile<String>(
                    title: Text('Ditolak'),
                    value: 'Ditolak',
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Batal'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: merahAkademik,
                ),
                onPressed: () {
                  Navigator.pop(dialogContext, statusTerpilih);
                },
                child: const Text('Simpan'),
              ),
            ],
          );
        },
      );
    },
  );

  if (status != null && status != pengajuan.status) {
    await _ubahStatus(pengajuan, status);
  }
}


  void _tampilkanPesan(
    String pesan, {
    Color warna = merahAkademik,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(pesan),
          backgroundColor: warna,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Color _warnaStatus(String status) {
    switch (status.toLowerCase()) {
      case 'disetujui':
        return Colors.green;
      case 'ditolak':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  IconData _ikonStatus(String status) {
    switch (status.toLowerCase()) {
      case 'disetujui':
        return Icons.check_circle_outline;
      case 'ditolak':
        return Icons.cancel_outlined;
      default:
        return Icons.hourglass_empty;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: latarFasKampus,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: teksUtama,
        elevation: 0,
        title: const Text(
          'Pengajuan Saya',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: _sedangMemuat ? null : _muatPengajuan,
            icon: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        color: merahAkademik,
        onRefresh: _muatPengajuan,
        child: _isiHalaman(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahPengajuan,
        backgroundColor: merahAkademik,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Ajukan Peminjaman',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _isiHalaman() {
    if (_sedangMemuat) {
      return const Center(
        child: CircularProgressIndicator(
          color: merahAkademik,
        ),
      );
    }

    if (_pesanError != null) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 100),
          const Icon(
            Icons.cloud_off_outlined,
            size: 64,
            color: Colors.redAccent,
          ),
          const SizedBox(height: 16),
          const Text(
            'Tidak dapat memuat pengajuan',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: teksUtama,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _pesanError!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: teksSekunder),
          ),
          const SizedBox(height: 20),
          Center(
            child: FilledButton.icon(
              onPressed: _muatPengajuan,
              style: FilledButton.styleFrom(
                backgroundColor: merahAkademik,
              ),
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ),
        ],
      );
    }

    if (_daftarPengajuan.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 100),
          Icon(
            Icons.assignment_outlined,
            size: 76,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          const Text(
            'Belum Ada Pengajuan',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: teksUtama,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Pengajuan peminjaman fasilitas kampus '
            'yang Anda buat akan muncul di halaman ini.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: teksSekunder,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 100),
        ],
      );
    }

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 100),
      children: [
        _ringkasanPengajuan(),
        const SizedBox(height: 20),
        const Text(
          'Riwayat Pengajuan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: teksUtama,
          ),
        ),
        const SizedBox(height: 12),
        ..._daftarPengajuan.map(_kartuPengajuan),
      ],
    );
  }

  Widget _ringkasanPengajuan() {
    final jumlahMenunggu = _daftarPengajuan
        .where((item) => item.status.toLowerCase() == 'menunggu')
        .length;

    final jumlahDisetujui = _daftarPengajuan
        .where((item) => item.status.toLowerCase() == 'disetujui')
        .length;

    final jumlahDitolak = _daftarPengajuan
        .where((item) => item.status.toLowerCase() == 'ditolak')
        .length;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ringkasan Pengajuan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: teksUtama,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _itemRingkasan(
                'Total',
                _daftarPengajuan.length,
                merahAkademik,
              ),
              _itemRingkasan(
                'Menunggu',
                jumlahMenunggu,
                Colors.orange,
              ),
              _itemRingkasan(
                'Disetujui',
                jumlahDisetujui,
                Colors.green,
              ),
              _itemRingkasan(
                'Ditolak',
                jumlahDitolak,
                Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _itemRingkasan(
    String judul,
    int jumlah,
    Color warna,
  ) {
    return Expanded(
      child: Column(
        children: [
          Text(
            jumlah.toString(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: warna,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            judul,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: teksSekunder,
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuPengajuan(DataPengajuan pengajuan) {
    final warna = _warnaStatus(pengajuan.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: merahAkademik.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.meeting_room_outlined,
                  color: merahAkademik,
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pengajuan.namaFasilitas,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: teksUtama,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      pengajuan.tanggal,
                      style: const TextStyle(
                        color: teksSekunder,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Aksi pengajuan',
                onSelected: (aksi) {
                  if (aksi == 'status') {
                    _pilihStatus(pengajuan);
                  } else if (aksi == 'hapus') {
                    _konfirmasiHapus(pengajuan);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'status',
                    child: Row(
                      children: [
                        Icon(Icons.edit_outlined, size: 19),
                        SizedBox(width: 8),
                        Text('Ubah Status'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'hapus',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: 19,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Hapus',
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 12),
          _barisInformasi(
            Icons.access_time,
            'Waktu',
            '${pengajuan.jamMulai} - ${pengajuan.jamSelesai}',
          ),
          const SizedBox(height: 8),
          _barisInformasi(
            Icons.description_outlined,
            'Keperluan',
            pengajuan.tujuan,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(
                _ikonStatus(pengajuan.status),
                color: warna,
                size: 17,
              ),
              const SizedBox(width: 6),
              Text(
                pengajuan.status,
                style: TextStyle(
                  color: warna,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => _pilihStatus(pengajuan),
                child: const Text(
                  'Ubah Status',
                  style: TextStyle(color: merahAkademik),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _barisInformasi(
    IconData ikon,
    String judul,
    String isi,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          ikon,
          size: 17,
          color: teksSekunder,
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 75,
          child: Text(
            judul,
            style: const TextStyle(
              color: teksSekunder,
              fontSize: 13,
            ),
          ),
        ),
        const Text(': '),
        Expanded(
          child: Text(
            isi,
            style: const TextStyle(
              color: teksUtama,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}
