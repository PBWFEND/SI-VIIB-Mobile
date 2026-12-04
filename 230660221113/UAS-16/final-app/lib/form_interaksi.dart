
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import 'data_pengajuan.dart';

/// Form pengajuan peminjaman fasilitas FasKampus.
class FormInteraksi extends StatefulWidget {
  const FormInteraksi({
    super.key,
    required this.daftarFasilitas,
    required this.onSimpan,
    this.fasilitasAwal,
  });

  final List<Map<String, String>> daftarFasilitas;
  final Map<String, String>? fasilitasAwal;
  final ValueChanged<DataPengajuan> onSimpan;

  @override
  State<FormInteraksi> createState() => _FormInteraksiState();
}

class _FormInteraksiState extends State<FormInteraksi> {
  final _formKey = GlobalKey<FormState>();

  final _tanggalController = TextEditingController();
  final _jamMulaiController = TextEditingController();
  final _jamSelesaiController = TextEditingController();
  final _tujuanController = TextEditingController();

  // Batas keamanan input.
  static const int _batasUkuranFile = 5 * 1024 * 1024;
  static const int _minimalTujuan = 5;
  static const int _maksimalTujuan = 200;

  static const List<String> _ekstensiDiizinkan = [
    'pdf',
    'doc',
    'docx',
  ];

  String? _fasilitasTerpilih;
  DateTime? _tanggal;
  TimeOfDay? _jamMulai;
  TimeOfDay? _jamSelesai;

  PlatformFile? _lampiran;
  String? _ukuranLampiran;

  bool _sedangMemilihLampiran = false;
  bool _sedangMenyimpan = false;

  @override
  void initState() {
    super.initState();

    final namaAwal = widget.fasilitasAwal?['nama'];

    final tersedia = widget.daftarFasilitas
        .map((fasilitas) => fasilitas['nama'])
        .whereType<String>()
        .toSet();

    _fasilitasTerpilih =
        namaAwal != null && tersedia.contains(namaAwal)
            ? namaAwal
            : null;
  }

  @override
  void dispose() {
    _tanggalController.dispose();
    _jamMulaiController.dispose();
    _jamSelesaiController.dispose();
    _tujuanController.dispose();

    super.dispose();
  }

  // Menampilkan pesan kepada pengguna.
  void _tampilkanPesan(String pesan) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(pesan)),
      );
  }

  // Mengubah ukuran file menjadi format yang mudah dibaca.
  String _formatUkuran(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    }

    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }

    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  // Memilih dan memvalidasi lampiran.
  Future<void> _pilihLampiran() async {
    if (_sedangMemilihLampiran || _sedangMenyimpan) {
      return;
    }

    setState(() {
      _sedangMemilihLampiran = true;
    });

    try {
      // Mempertahankan API FilePicker dari kode awal.
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );

      if (!mounted) return;

      if (file == null) {
        _tampilkanPesan(
          'Pemilihan dokumen dibatalkan.',
        );
        return;
      }

      // Memeriksa ukuran file.
      final ukuran = file.lengthSync() ?? await file.length();

      if (!mounted) return;

      if (ukuran == null || ukuran <= 0) {
        _tampilkanPesan(
          'File kosong atau ukuran file tidak dapat dibaca.',
        );
        return;
      }

      // Ukuran maksimal 5 MB.
      if (ukuran > _batasUkuranFile) {
        _tampilkanPesan(
          'Ukuran dokumen maksimal 5 MB.',
        );
        return;
      }

      // Memeriksa ekstensi file.
      final ekstensi = file.extension?.toLowerCase();

      if (ekstensi == null ||
          !_ekstensiDiizinkan.contains(ekstensi)) {
        _tampilkanPesan(
          'Format dokumen harus PDF, DOC, atau DOCX.',
        );
        return;
      }

      setState(() {
        _lampiran = file;
        _ukuranLampiran = _formatUkuran(ukuran);
      });

      _tampilkanPesan(
        'Dokumen berhasil dipilih.',
      );
    } catch (_) {
      _tampilkanPesan(
        'Dokumen gagal dipilih. Silakan coba kembali.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _sedangMemilihLampiran = false;
        });
      }
    }
  }

  // Menghapus lampiran.
  void _hapusLampiran() {
    if (_sedangMenyimpan) return;

    setState(() {
      _lampiran = null;
      _ukuranLampiran = null;
    });

    _tampilkanPesan(
      'Lampiran dihapus dari form.',
    );
  }

  // Mengambil tanggal hari ini.
  DateTime _hariIni() {
    final sekarang = DateTime.now();

    return DateTime(
      sekarang.year,
      sekarang.month,
      sekarang.day,
    );
  }

  // Memilih tanggal peminjaman.
  Future<void> _pilihTanggal() async {
    if (_sedangMenyimpan) return;

    final sekarang = DateTime.now();
    final hariIni = _hariIni();

    final tanggalDipilih = await showDatePicker(
      context: context,
      initialDate: _tanggal != null &&
              !_tanggal!.isBefore(hariIni)
          ? _tanggal!
          : hariIni,
      firstDate: hariIni,
      lastDate: DateTime(
        sekarang.year + 1,
        12,
        31,
      ),
      helpText: 'Pilih tanggal peminjaman',
    );

    if (tanggalDipilih != null && mounted) {
      setState(() {
        _tanggal = tanggalDipilih;

        _tanggalController.text =
            '${tanggalDipilih.day.toString().padLeft(2, '0')}/'
            '${tanggalDipilih.month.toString().padLeft(2, '0')}/'
            '${tanggalDipilih.year}';
      });
    }
  }

  // Memilih jam mulai atau jam selesai.
  Future<void> _pilihJam({
    required bool jamMulai,
  }) async {
    if (_sedangMenyimpan) return;

    final jamDipilih = await showTimePicker(
      context: context,
      initialTime: jamMulai
          ? (_jamMulai ??
              const TimeOfDay(hour: 8, minute: 0))
          : (_jamSelesai ??
              const TimeOfDay(hour: 9, minute: 0)),
      helpText: jamMulai
          ? 'Pilih jam mulai'
          : 'Pilih jam selesai',
    );

    if (jamDipilih != null && mounted) {
      setState(() {
        if (jamMulai) {
          _jamMulai = jamDipilih;
          _jamMulaiController.text =
              jamDipilih.format(context);
        } else {
          _jamSelesai = jamDipilih;
          _jamSelesaiController.text =
              jamDipilih.format(context);
        }
      });
    }
  }

  // Mengubah jam menjadi menit.
  int _menit(TimeOfDay waktu) {
    return waktu.hour * 60 + waktu.minute;
  }

  // Memvalidasi tanggal.
  bool _validasiTanggal() {
    if (_tanggal == null) {
      _tampilkanPesan(
        'Tanggal peminjaman wajib dipilih.',
      );
      return false;
    }

    if (_tanggal!.isBefore(_hariIni())) {
      _tampilkanPesan(
        'Tanggal peminjaman tidak boleh di masa lalu.',
      );
      return false;
    }

    return true;
  }

  // Memvalidasi rentang waktu.
  bool _validasiWaktu() {
    if (_jamMulai == null || _jamSelesai == null) {
      _tampilkanPesan(
        'Jam mulai dan jam selesai wajib dipilih.',
      );
      return false;
    }

    if (_menit(_jamSelesai!) <= _menit(_jamMulai!)) {
      _tampilkanPesan(
        'Jam selesai harus lebih akhir daripada jam mulai.',
      );
      return false;
    }

    return true;
  }

  // Proses pengiriman pengajuan.
  Future<void> _kirimPengajuan() async {
    if (_sedangMenyimpan || _sedangMemilihLampiran) {
      return;
    }

    // Validasi formulir.
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    if (_fasilitasTerpilih == null) {
      _tampilkanPesan(
        'Fasilitas wajib dipilih.',
      );
      return;
    }

    if (!_validasiTanggal()) return;

    if (!_validasiWaktu()) return;

    // Mengambil dan membersihkan input.
    final fasilitas = _fasilitasTerpilih!;
    final tanggal = _tanggalController.text;
    final jamMulai = _jamMulaiController.text;
    final jamSelesai = _jamSelesaiController.text;
    final tujuan = _tujuanController.text.trim();

    setState(() {
      _sedangMenyimpan = true;
    });

    try {
      final dikonfirmasi = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text(
              'Konfirmasi Peminjaman',
            ),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Periksa kembali data pengajuan kamu:',
                  ),
                  const SizedBox(height: 16),
                  Text('Fasilitas: $fasilitas'),
                  Text('Tanggal: $tanggal'),
                  Text(
                    'Waktu: $jamMulai - $jamSelesai',
                  ),
                  const SizedBox(height: 8),
                  const Text('Tujuan peminjaman:'),
                  Text(tujuan),
                  const SizedBox(height: 12),
                  const Text('Lampiran dokumen:'),
                  Text(
                    _lampiran?.name ??
                        'Tidak ada lampiran',
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Pengajuan akan diteruskan ke proses '
                    'penyimpanan lokal. Lampiran yang dipilih '
                    'belum disimpan secara permanen.',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext, false);
                },
                child: const Text('Periksa Lagi'),
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pop(dialogContext, true);
                },
                child: const Text('Konfirmasi'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      if (dikonfirmasi != true) {
        setState(() {
          _sedangMenyimpan = false;
        });
        return;
      }

      // Membuat data pengajuan.
      final pengajuan = DataPengajuan(
        id: DateTime.now()
            .microsecondsSinceEpoch
            .toString(),
        namaFasilitas: fasilitas,
        tanggal: tanggal,
        jamMulai: jamMulai,
        jamSelesai: jamSelesai,
        tujuan: tujuan,
        status: 'Menunggu',
      );

      // Mengirim data ke proses penyimpanan lokal.
      widget.onSimpan(pengajuan);

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (_) {
      _tampilkanPesan(
        'Pengajuan gagal disimpan. Silakan coba kembali.',
      );

      if (mounted) {
        setState(() {
          _sedangMenyimpan = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Peminjaman'),
        backgroundColor: const Color(0xFFB21F32),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Ajukan Peminjaman Fasilitas',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Isi informasi berikut untuk mengajukan '
              'peminjaman fasilitas kampus.',
            ),
            const SizedBox(height: 24),

            // PILIH FASILITAS
            DropdownButtonFormField<String>(
              initialValue: _fasilitasTerpilih,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Pilih Fasilitas',
                prefixIcon: Icon(
                  Icons.meeting_room_outlined,
                ),
                border: OutlineInputBorder(),
              ),
              items: widget.daftarFasilitas.map((fasilitas) {
                final nama = fasilitas['nama'] ?? '';

                return DropdownMenuItem<String>(
                  value: nama,
                  child: Text(nama),
                );
              }).toList(),
              onChanged: _sedangMenyimpan
                  ? null
                  : (value) {
                      setState(() {
                        _fasilitasTerpilih = value;
                      });
                    },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Pilih fasilitas yang akan dipinjam.';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            // TANGGAL PEMINJAMAN
            TextFormField(
              controller: _tanggalController,
              readOnly: true,
              onTap: _pilihTanggal,
              decoration: const InputDecoration(
                labelText: 'Tanggal Peminjaman',
                hintText: 'Pilih tanggal',
                prefixIcon: Icon(Icons.calendar_today),
                suffixIcon: Icon(Icons.arrow_drop_down),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (_tanggal == null ||
                    value == null ||
                    value.isEmpty) {
                  return 'Tanggal peminjaman wajib dipilih.';
                }

                if (_tanggal!.isBefore(_hariIni())) {
                  return 'Tanggal tidak boleh di masa lalu.';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            // JAM MULAI
            TextFormField(
              controller: _jamMulaiController,
              readOnly: true,
              onTap: () => _pilihJam(jamMulai: true),
              decoration: const InputDecoration(
                labelText: 'Jam Mulai',
                hintText: 'Pilih jam mulai',
                prefixIcon: Icon(Icons.access_time),
                suffixIcon: Icon(Icons.arrow_drop_down),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (_jamMulai == null ||
                    value == null ||
                    value.isEmpty) {
                  return 'Jam mulai wajib dipilih.';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            // JAM SELESAI
            TextFormField(
              controller: _jamSelesaiController,
              readOnly: true,
              onTap: () => _pilihJam(jamMulai: false),
              decoration: const InputDecoration(
                labelText: 'Jam Selesai',
                hintText: 'Pilih jam selesai',
                prefixIcon: Icon(Icons.access_time_filled),
                suffixIcon: Icon(Icons.arrow_drop_down),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (_jamSelesai == null ||
                    value == null ||
                    value.isEmpty) {
                  return 'Jam selesai wajib dipilih.';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            // TUJUAN PEMINJAMAN
            TextFormField(
              controller: _tujuanController,
              maxLines: 3,
              maxLength: _maksimalTujuan,
              textCapitalization:
                  TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Tujuan Peminjaman',
                hintText:
                    'Contoh: kegiatan diskusi mahasiswa',
                prefixIcon: Icon(
                  Icons.description_outlined,
                ),
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final tujuan = value?.trim() ?? '';

                if (tujuan.isEmpty) {
                  return 'Tujuan peminjaman wajib diisi.';
                }

                if (tujuan.length < _minimalTujuan) {
                  return 'Tujuan minimal 5 karakter.';
                }

                if (tujuan.length > _maksimalTujuan) {
                  return 'Tujuan maksimal 200 karakter.';
                }

                return null;
              },
            ),
            const SizedBox(height: 20),

            // LAMPIRAN DOKUMEN
            const Text(
              'Lampiran Dokumen',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Lampirkan surat izin atau proposal kegiatan '
              'dalam format PDF, DOC, atau DOCX. '
              'Ukuran maksimal 5 MB.',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: _sedangMemilihLampiran ||
                      _sedangMenyimpan
                  ? null
                  : _pilihLampiran,
              icon: _sedangMemilihLampiran
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.attach_file),
              label: Text(
                _sedangMemilihLampiran
                    ? 'Memilih dokumen...'
                    : _lampiran == null
                        ? 'Pilih Dokumen'
                        : 'Ganti Dokumen',
              ),
            ),

            // INFORMASI LAMPIRAN
            if (_lampiran != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(
                    alpha: 0.08,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.green.withValues(
                      alpha: 0.3,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.insert_drive_file,
                      color: Colors.green,
                      size: 30,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            _lampiran!.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _ukuranLampiran ??
                                'Ukuran tidak diketahui',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Hapus lampiran',
                      onPressed: _sedangMenyimpan
                          ? null
                          : _hapusLampiran,
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 24),

            // TOMBOL PENGAJUAN
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _sedangMenyimpan ||
                        _sedangMemilihLampiran
                    ? null
                    : _kirimPengajuan,
                icon: _sedangMenyimpan
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(
                  _sedangMenyimpan
                      ? 'Memproses...'
                      : 'Lanjutkan Pengajuan',
                ),
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              'Data pengajuan diteruskan ke proses '
              'penyimpanan lokal. Penyimpanan file lampiran '
              'secara permanen belum diterapkan.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}