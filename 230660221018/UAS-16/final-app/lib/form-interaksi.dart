import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import 'models/pengajuan.dart';
import 'services/dokumen_service.dart';

class FormInteraksiPage extends StatefulWidget {
  final Pengajuan? pengajuanAwal;

  const FormInteraksiPage({super.key, this.pengajuanAwal});

  @override
  State<FormInteraksiPage> createState() => _FormInteraksiPageState();
}

class _FormInteraksiPageState extends State<FormInteraksiPage> {
  static const Color primary = Color(0xFF2457C5);
  static const Color ink = Color(0xFF182B49);
  static const Color muted = Color(0xFF718096);
  static const Color line = Color(0xFFE2E8F0);

  final _formKey = GlobalKey<FormState>();

  final _semesterController = TextEditingController();
  final _prodiController = TextEditingController(text: 'Sistem Informasi');
  final _tempatController = TextEditingController();
  final _alamatController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _topikController = TextEditingController();
  final _mataKuliahController = TextEditingController();

  final List<_AnggotaController> _anggota = [];

  final DokumenService _dokumenService = DokumenService();

  String? _jenisPengajuan;
  String _jenisPelaksanaan = 'Individu';

  DateTime? _tanggalMulai;
  DateTime? _tanggalSelesai;

  bool _untukMataKuliah = false;
  bool _sedangMengirim = false;
  bool _sedangMemilihDokumen = false;

  PlatformFile? _dokumenTerpilih;

  String? _namaDokumenTersimpan;
  bool _dokumenLamaDihapus = false;

  bool get _isEdit => widget.pengajuanAwal != null;

  bool get _isObservasi => _jenisPengajuan == 'Observasi';

  bool get _isKelompok => _isObservasi && _jenisPelaksanaan == 'Kelompok';

  String? get _namaDokumenTampil {
    if (_dokumenTerpilih != null) {
      return _dokumenTerpilih!.name;
    }

    if (_dokumenLamaDihapus) {
      return null;
    }

    return _namaDokumenTersimpan;
  }

  @override
  void initState() {
    super.initState();

    final data = widget.pengajuanAwal;

    if (data == null) {
      _anggota.add(_AnggotaController());
      return;
    }

    _isiDataAwal(data);
  }

  void _isiDataAwal(Pengajuan data) {
    _jenisPengajuan = data.jenisPengajuan;
    _jenisPelaksanaan = data.jenisPelaksanaan;

    _semesterController.text = data.semester;
    _prodiController.text = data.programStudi;
    _tempatController.text = data.tempat;
    _alamatController.text = data.alamat;
    _whatsappController.text = data.whatsapp;
    _topikController.text = data.topik;
    _mataKuliahController.text = data.mataKuliah ?? '';

    _untukMataKuliah = data.untukMataKuliah;

    _tanggalMulai = _parseTanggal(data.tanggalMulai);
    _tanggalSelesai = _parseTanggal(data.tanggalSelesai);

    _namaDokumenTersimpan = data.dokumenPendukungNama;

    for (final anggota in data.anggota) {
      _anggota.add(
        _AnggotaController(namaAwal: anggota.nama, nimAwal: anggota.nimNpm),
      );
    }

    if (_anggota.isEmpty) {
      _anggota.add(_AnggotaController());
    }

    if (_jenisPengajuan == 'Penelitian Skripsi') {
      _jenisPelaksanaan = 'Individu';
    }
  }

  DateTime? _parseTanggal(String value) {
    if (value.trim().isEmpty) return null;

    final iso = DateTime.tryParse(value.trim());

    if (iso != null) {
      return DateTime(iso.year, iso.month, iso.day);
    }

    final pola = RegExp(r'^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$');

    final hasil = pola.firstMatch(value.trim());

    if (hasil == null) return null;

    final hari = int.tryParse(hasil.group(1)!);
    final bulan = int.tryParse(hasil.group(2)!);
    final tahun = int.tryParse(hasil.group(3)!);

    if (hari == null || bulan == null || tahun == null) {
      return null;
    }

    if (bulan < 1 || bulan > 12 || hari < 1 || hari > 31) {
      return null;
    }

    final tanggal = DateTime(tahun, bulan, hari);

    if (tanggal.year != tahun ||
        tanggal.month != bulan ||
        tanggal.day != hari) {
      return null;
    }

    return tanggal;
  }

  @override
  void dispose() {
    _semesterController.dispose();
    _prodiController.dispose();
    _tempatController.dispose();
    _alamatController.dispose();
    _whatsappController.dispose();
    _topikController.dispose();
    _mataKuliahController.dispose();

    for (final anggota in _anggota) {
      anggota.dispose();
    }

    super.dispose();
  }

  String _formatTanggal(DateTime? tanggal) {
    if (tanggal == null) return 'Pilih tanggal';

    const bulan = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];

    return '${tanggal.day} ${bulan[tanggal.month - 1]} ${tanggal.year}';
  }

  Future<void> _pilihTanggal({required bool mulai}) async {
    final sekarang = DateTime.now();

    final tanggal = await showDatePicker(
      context: context,
      initialDate: mulai
          ? (_tanggalMulai ?? sekarang)
          : (_tanggalSelesai ?? _tanggalMulai ?? sekarang),
      firstDate: mulai
          ? DateTime(sekarang.year - 1)
          : (_tanggalMulai ?? DateTime(sekarang.year - 1)),
      lastDate: DateTime(sekarang.year + 5),
      helpText: mulai
          ? 'Pilih tanggal mulai kegiatan'
          : 'Pilih tanggal selesai kegiatan',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (tanggal == null || !mounted) return;

    setState(() {
      if (mulai) {
        _tanggalMulai = tanggal;

        if (_tanggalSelesai != null && _tanggalSelesai!.isBefore(tanggal)) {
          _tanggalSelesai = null;
        }
      } else {
        _tanggalSelesai = tanggal;
      }
    });
  }

  Future<void> _pilihDokumen() async {
    if (_sedangMemilihDokumen) return;

    setState(() {
      _sedangMemilihDokumen = true;
    });

    try {
      final dokumen = await _dokumenService.pilihDokumenPendukung();

      if (!mounted) return;

      if (dokumen != null) {
        setState(() {
          _dokumenTerpilih = dokumen;
          _dokumenLamaDihapus = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Dokumen gagal dipilih: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _sedangMemilihDokumen = false;
        });
      }
    }
  }

  void _hapusDokumen() {
    setState(() {
      _dokumenTerpilih = null;
      _dokumenLamaDihapus = true;
    });
  }

  void _tambahAnggota() {
    setState(() {
      _anggota.add(_AnggotaController());
    });
  }

  void _hapusAnggota(int index) {
    if (_anggota.length <= 1) return;

    final anggota = _anggota.removeAt(index);
    anggota.dispose();

    setState(() {});
  }

  void _aturAnggotaIndividu() {
    while (_anggota.length > 1) {
      _anggota.removeLast().dispose();
    }

    if (_anggota.isEmpty) {
      _anggota.add(_AnggotaController());
    }
  }

  String? _wajibDiisi(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Kolom ini wajib diisi.';
    }

    if (value.trim().length < 2) {
      return 'Minimal 2 karakter.';
    }

    return null;
  }

  String? _validasiNama(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama mahasiswa wajib diisi.';
    }

    if (value.trim().length < 3) {
      return 'Nama minimal 3 karakter.';
    }

    if (value.trim().length > 100) {
      return 'Nama maksimal 100 karakter.';
    }

    return null;
  }

  String? _validasiNim(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'NIM/NPM wajib diisi.';
    }

    if (!RegExp(r'^[0-9]{6,20}$').hasMatch(value.trim())) {
      return 'NIM/NPM harus berupa 6–20 digit angka.';
    }

    return null;
  }

  String? _validasiSemester(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tingkat/semester wajib diisi.';
    }

    final teks = value.trim().toLowerCase().replaceFirst('semester', '').trim();

    final semester = int.tryParse(teks);

    if (semester == null || semester < 1 || semester > 14) {
      return 'Masukkan semester berupa angka 1–14.';
    }

    return null;
  }

  String? _validasiWhatsApp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nomor WhatsApp wajib diisi.';
    }

    final nomor = value.replaceAll(RegExp(r'[\s\-+()]'), '');

    if (!RegExp(r'^[0-9]{9,15}$').hasMatch(nomor)) {
      return 'Masukkan nomor WhatsApp yang valid (9–15 digit).';
    }

    return null;
  }

  String? _validasiTopik(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Topik penelitian/observasi wajib diisi.';
    }

    if (value.trim().length < 5) {
      return 'Topik minimal 5 karakter.';
    }

    if (value.trim().length > 500) {
      return 'Topik maksimal 500 karakter.';
    }

    return null;
  }

  void _kirimPengajuan() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    if (_tanggalMulai == null || _tanggalSelesai == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih tanggal mulai dan selesai kegiatan.'),
        ),
      );

      return;
    }

    if (_tanggalSelesai!.isBefore(_tanggalMulai!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tanggal selesai tidak boleh sebelum tanggal mulai.'),
        ),
      );

      return;
    }

    if (_anggota.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data anggota mahasiswa belum tersedia.')),
      );

      return;
    }

    final daftarAnggota = _anggota
        .asMap()
        .entries
        .map((entry) {
          final index = entry.key;
          final anggota = entry.value;

          return '${index + 1}. '
              '${anggota.nama.text.trim()}'
              ' — NIM/NPM: ${anggota.nim.text.trim()}';
        })
        .join('\n');

    final ringkasan = <String>[
      'Jenis pengajuan: $_jenisPengajuan',
      if (_isObservasi) 'Pelaksanaan: $_jenisPelaksanaan',
      'Anggota:\n$daftarAnggota',
      'Tingkat/semester: ${_semesterController.text.trim()}',
      'Program studi: ${_prodiController.text.trim()}',
      'Tempat: ${_tempatController.text.trim()}',
      'Alamat: ${_alamatController.text.trim()}',
      'WhatsApp: ${_whatsappController.text.trim()}',
      'Periode: ${_formatTanggal(_tanggalMulai)}'
          ' – ${_formatTanggal(_tanggalSelesai)}',
      'Topik: ${_topikController.text.trim()}',
      if (_namaDokumenTampil != null) 'Dokumen pendukung: $_namaDokumenTampil',
      if (_isObservasi && _untukMataKuliah)
        'Mata kuliah: ${_mataKuliahController.text.trim()}',
    ].join('\n\n');

    setState(() {
      _sedangMengirim = true;
    });

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(_isEdit ? 'Periksa Perubahan' : 'Periksa Pengajuan'),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: SelectableText(
                ringkasan,
                style: const TextStyle(fontSize: 13, height: 1.6, color: ink),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Periksa Kembali'),
            ),
            FilledButton(
              onPressed: () {
                final hasil = <String, dynamic>{
                  'jenisPengajuan': _jenisPengajuan!,
                  'jenisPelaksanaan': _isObservasi
                      ? _jenisPelaksanaan
                      : 'Individu',
                  'anggota': _anggota.map((anggota) {
                    return <String, String>{
                      'nama': anggota.nama.text.trim(),
                      'nimNpm': anggota.nim.text.trim(),
                    };
                  }).toList(),
                  'semester': _semesterController.text.trim(),
                  'programStudi': _prodiController.text.trim(),
                  'whatsapp': _whatsappController.text.trim(),
                  'tempat': _tempatController.text.trim(),
                  'alamat': _alamatController.text.trim(),
                  'tanggalMulai': _tanggalMulai!,
                  'tanggalSelesai': _tanggalSelesai!,
                  'topik': _topikController.text.trim(),
                  'dokumenPendukungNama': _namaDokumenTampil,
                  'untukMataKuliah': _isObservasi && _untukMataKuliah,
                  'mataKuliah': _isObservasi && _untukMataKuliah
                      ? _mataKuliahController.text.trim()
                      : null,
                };

                setState(() {
                  _sedangMengirim = false;
                });

                Navigator.pop(dialogContext);
                Navigator.pop(context, hasil);
              },
              child: Text(_isEdit ? 'Simpan Perubahan' : 'Selesai'),
            ),
          ],
        );
      },
    ).then((_) {
      if (mounted && _sedangMengirim) {
        setState(() {
          _sedangMengirim = false;
        });
      }
    });
  }

  InputDecoration _dekorasi({
    required String label,
    String? hint,
    IconData? ikon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: ikon == null ? null : Icon(ikon, size: 20),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
    );
  }

  Widget _kolomTeks({
    required TextEditingController controller,
    required String label,
    String? hint,
    IconData? ikon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator ?? _wajibDiisi,
      decoration: _dekorasi(label: label, hint: hint, ikon: ikon),
    );
  }

  Widget _judulBagian(String nomor, String judul, String deskripsi) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF0FF),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              nomor,
              style: const TextStyle(
                color: primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  deskripsi,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuBagian({
    required String nomor,
    required String judul,
    required String deskripsi,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_judulBagian(nomor, judul, deskripsi), ...children],
      ),
    );
  }

  Widget _jarak([double tinggi = 15]) {
    return SizedBox(height: tinggi);
  }

  Widget _buildPilihanJenis() {
    return DropdownButtonFormField<String>(
      initialValue: _jenisPengajuan,
      isExpanded: true,
      decoration: _dekorasi(
        label: 'Jenis surat',
        hint: 'Pilih jenis pengajuan',
        ikon: Icons.description_outlined,
      ),
      items: const [
        DropdownMenuItem(
          value: 'Penelitian Skripsi',
          child: Text('Penelitian Skripsi'),
        ),
        DropdownMenuItem(value: 'Observasi', child: Text('Observasi')),
      ],
      validator: (value) {
        if (value == null) {
          return 'Pilih jenis pengajuan.';
        }

        return null;
      },
      onChanged: (value) {
        setState(() {
          _jenisPengajuan = value;

          if (value == 'Penelitian Skripsi') {
            _jenisPelaksanaan = 'Individu';
            _untukMataKuliah = false;
            _mataKuliahController.clear();
            _aturAnggotaIndividu();
          }
        });
      },
    );
  }

  Widget _buildAnggota() {
    return Column(
      children: [
        for (int i = 0; i < _anggota.length; i++) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFD),
              border: Border.all(color: line),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _isKelompok ? 'Anggota ${i + 1}' : 'Data Mahasiswa',
                        style: const TextStyle(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (_isKelompok && _anggota.length > 1)
                      IconButton(
                        tooltip: 'Hapus anggota',
                        onPressed: () => _hapusAnggota(i),
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.redAccent,
                        ),
                      ),
                  ],
                ),
                _jarak(10),
                TextFormField(
                  controller: _anggota[i].nama,
                  decoration: _dekorasi(
                    label: 'Nama lengkap',
                    hint: 'Masukkan nama mahasiswa',
                    ikon: Icons.person_outline_rounded,
                  ),
                  validator: _validasiNama,
                ),
                _jarak(),
                TextFormField(
                  controller: _anggota[i].nim,
                  decoration: _dekorasi(
                    label: 'NIM/NPM',
                    hint: 'Masukkan nomor mahasiswa',
                    ikon: Icons.badge_outlined,
                  ),
                  validator: _validasiNim,
                ),
              ],
            ),
          ),
          _jarak(12),
        ],
        if (_isKelompok)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: _tambahAnggota,
              icon: const Icon(Icons.person_add_alt_1_rounded),
              label: const Text('Tambah Anggota'),
              style: OutlinedButton.styleFrom(
                foregroundColor: primary,
                side: const BorderSide(color: primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildRentangTanggal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _tombolTanggal(
                label: 'Tanggal mulai',
                tanggal: _tanggalMulai,
                onTap: () => _pilihTanggal(mulai: true),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _tombolTanggal(
                label: 'Tanggal selesai',
                tanggal: _tanggalSelesai,
                onTap: () => _pilihTanggal(mulai: false),
              ),
            ),
          ],
        ),
        if (_tanggalMulai != null && _tanggalSelesai != null) ...[
          _jarak(10),
          Text(
            _tanggalSelesai!.isBefore(_tanggalMulai!)
                ? 'Tanggal selesai harus setelah atau sama dengan tanggal mulai.'
                : 'Periode: ${_tanggalSelesai!.difference(_tanggalMulai!).inDays + 1} hari kalender',
            style: TextStyle(
              fontSize: 12,
              color: _tanggalSelesai!.isBefore(_tanggalMulai!)
                  ? Colors.redAccent
                  : muted,
            ),
          ),
        ],
      ],
    );
  }

  Widget _tombolTanggal({
    required String label,
    required DateTime? tanggal,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: InputDecorator(
        decoration: _dekorasi(
          label: label,
          ikon: Icons.calendar_month_outlined,
        ),
        child: Text(
          _formatTanggal(tanggal),
          style: TextStyle(
            fontSize: 13,
            color: tanggal == null ? muted : ink,
            fontWeight: tanggal == null ? FontWeight.normal : FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildDokumen() {
    final namaDokumen = _namaDokumenTampil;

    return Column(
      children: [
        if (namaDokumen == null)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFD),
              border: Border.all(color: line),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.attach_file_rounded, color: primary, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Belum ada dokumen dipilih',
                        style: TextStyle(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Format yang didukung: PDF, DOC, DOCX',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF0FF),
              border: Border.all(color: const Color(0xFFB9CCF5)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.insert_drive_file_outlined,
                  color: primary,
                  size: 30,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        namaDokumen,
                        style: const TextStyle(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _dokumenTerpilih == null
                            ? 'Dokumen tersimpan'
                            : 'Dokumen baru berhasil dipilih',
                        style: const TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus dokumen',
                  onPressed: _hapusDokumen,
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ),
        _jarak(12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _sedangMemilihDokumen ? null : _pilihDokumen,
            icon: _sedangMemilihDokumen
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.folder_open_outlined),
            label: Text(
              _sedangMemilihDokumen
                  ? 'Memilih dokumen...'
                  : (namaDokumen == null ? 'Pilih Dokumen' : 'Ganti Dokumen'),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: primary,
              side: const BorderSide(color: primary),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        title: Text(
          _isEdit ? 'Edit Pengajuan Surat' : 'Form Pengajuan Surat',
          style: const TextStyle(color: ink, fontWeight: FontWeight.w800),
        ),
        backgroundColor: Colors.white,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF244FAE), Color(0xFF3476E8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(21),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.assignment_outlined,
                          color: Colors.white,
                          size: 34,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          _isEdit
                              ? 'Perbarui Pengajuan Akademik'
                              : 'Pengajuan Surat Akademik',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Lengkapi data dengan benar agar '
                          'pengajuan penelitian atau observasi '
                          'dapat diproses sesuai kebutuhan akademik.',
                          style: TextStyle(
                            color: Colors.white,
                            height: 1.6,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _jarak(20),

                  _kartuBagian(
                    nomor: '01',
                    judul: 'Jenis Pengajuan',
                    deskripsi:
                        'Pilih jenis kegiatan untuk menampilkan '
                        'kolom yang sesuai.',
                    children: [
                      _buildPilihanJenis(),
                      if (_isObservasi) ...[
                        _jarak(16),
                        const Text(
                          'Pelaksanaan observasi',
                          style: TextStyle(
                            color: ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        _jarak(8),
                        SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(
                              value: 'Individu',
                              label: Text('Individu'),
                              icon: Icon(Icons.person_outline),
                            ),
                            ButtonSegment(
                              value: 'Kelompok',
                              label: Text('Kelompok'),
                              icon: Icon(Icons.groups_outlined),
                            ),
                          ],
                          selected: {_jenisPelaksanaan},
                          onSelectionChanged: (values) {
                            setState(() {
                              _jenisPelaksanaan = values.first;

                              if (_jenisPelaksanaan == 'Individu') {
                                _aturAnggotaIndividu();
                              }
                            });
                          },
                          style: SegmentedButton.styleFrom(
                            foregroundColor: primary,
                            selectedForegroundColor: primary,
                            selectedBackgroundColor: const Color(0xFFEAF0FF),
                          ),
                        ),
                      ],
                    ],
                  ),

                  _jarak(16),

                  _kartuBagian(
                    nomor: '02',
                    judul: 'Identitas Mahasiswa',
                    deskripsi: _isKelompok
                        ? 'Masukkan identitas seluruh anggota kelompok.'
                        : 'Isi identitas mahasiswa yang mengajukan.',
                    children: [
                      _buildAnggota(),
                      _kolomTeks(
                        controller: _semesterController,
                        label: 'Tingkat / Semester',
                        hint: 'Contoh: Semester 7',
                        ikon: Icons.school_outlined,
                        validator: _validasiSemester,
                      ),
                      _jarak(),
                      _kolomTeks(
                        controller: _prodiController,
                        label: 'Program Studi',
                        hint: 'Masukkan program studi',
                        ikon: Icons.account_balance_outlined,
                      ),
                      _jarak(),
                      _kolomTeks(
                        controller: _whatsappController,
                        label: 'Nomor WhatsApp',
                        hint: 'Contoh: 081XXXXXXXXX',
                        ikon: Icons.phone_android_outlined,
                        keyboardType: TextInputType.phone,
                        validator: _validasiWhatsApp,
                      ),
                    ],
                  ),

                  _jarak(16),

                  _kartuBagian(
                    nomor: '03',
                    judul: 'Informasi Kegiatan',
                    deskripsi: 'Jelaskan lokasi, periode, dan tujuan kegiatan.',
                    children: [
                      _kolomTeks(
                        controller: _tempatController,
                        label: 'Tempat Penelitian / Observasi',
                        hint: 'Nama perusahaan, sekolah, atau instansi',
                        ikon: Icons.business_outlined,
                      ),
                      _jarak(),
                      _kolomTeks(
                        controller: _alamatController,
                        label: 'Alamat Lengkap',
                        hint: 'Jalan, desa/kelurahan, kecamatan, kota',
                        ikon: Icons.location_on_outlined,
                        maxLines: 3,
                      ),
                      _jarak(),
                      const Text(
                        'Lama Penelitian / Observasi',
                        style: TextStyle(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      _jarak(9),
                      _buildRentangTanggal(),
                      _jarak(),
                      _kolomTeks(
                        controller: _topikController,
                        label: 'Topik Penelitian / Observasi',
                        hint: 'Tuliskan topik atau fokus kegiatan',
                        ikon: Icons.topic_outlined,
                        maxLines: 3,
                        validator: _validasiTopik,
                      ),
                      if (_isObservasi) ...[
                        _jarak(18),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFD),
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: line),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tujuan observasi',
                                style: TextStyle(
                                  color: ink,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Aktifkan jika observasi dilakukan '
                                'untuk memenuhi tugas mata kuliah.',
                                style: TextStyle(
                                  color: muted,
                                  fontSize: 12,
                                  height: 1.5,
                                ),
                              ),
                              SwitchListTile(
                                contentPadding: EdgeInsets.zero,
                                title: const Text(
                                  'Untuk tugas mata kuliah',
                                  style: TextStyle(fontSize: 13),
                                ),
                                value: _untukMataKuliah,
                                activeThumbColor: primary,
                                onChanged: (value) {
                                  setState(() {
                                    _untukMataKuliah = value;

                                    if (!value) {
                                      _mataKuliahController.clear();
                                    }
                                  });
                                },
                              ),
                              if (_untukMataKuliah) ...[
                                _jarak(8),
                                _kolomTeks(
                                  controller: _mataKuliahController,
                                  label: 'Nama Mata Kuliah',
                                  hint: 'Masukkan nama mata kuliah',
                                  ikon: Icons.menu_book_outlined,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),

                  _jarak(16),

                  _kartuBagian(
                    nomor: '04',
                    judul: 'Dokumen Pendukung',
                    deskripsi:
                        'Pilih satu berkas pendukung (PDF, DOC, atau DOCX). '
                        'Bagian ini bersifat opsional.',
                    children: [_buildDokumen()],
                  ),

                  _jarak(20),

                  SizedBox(
                    height: 54,
                    child: FilledButton.icon(
                      onPressed: _sedangMengirim ? null : _kirimPengajuan,
                      icon: const Icon(Icons.fact_check_outlined),
                      label: Text(
                        _isEdit ? 'Periksa Perubahan' : 'Periksa Pengajuan',
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  _jarak(12),

                  const Text(
                    'Periksa kembali data sebelum melanjutkan. '
                    'Pada prototipe ini, data akan dikembalikan '
                    'ke halaman daftar untuk diproses.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted, fontSize: 11, height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnggotaController {
  final TextEditingController nama;
  final TextEditingController nim;

  _AnggotaController({String namaAwal = '', String nimAwal = ''})
    : nama = TextEditingController(text: namaAwal),
      nim = TextEditingController(text: nimAwal);

  void dispose() {
    nama.dispose();
    nim.dispose();
  }
}
