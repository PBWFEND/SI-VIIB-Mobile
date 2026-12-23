import 'package:flutter/material.dart';

import '../../../../models/data_pengajuan.dart';
import '../../../../models/status_pengajuan.dart';
import '../../../../state/labkit_controller.dart';
import '../../../../theme/labkit_theme.dart';
import '../../../../utils/validators.dart';

class HalamanFormPengajuan extends StatefulWidget {
  const HalamanFormPengajuan({
    super.key,
    required this.controller,
    this.initialAlatId,
  });

  final LabKitController controller;
  final int? initialAlatId;

  @override
  State<HalamanFormPengajuan> createState() => _HalamanFormPengajuanState();
}

class _HalamanFormPengajuanState extends State<HalamanFormPengajuan> {
  final _formKey = GlobalKey<FormState>();
  final _namaPemohonController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _durasiController = TextEditingController();
  final _keperluanController = TextEditingController();

  String? _alatId;

  @override
  void initState() {
    super.initState();
    final tersedia = widget.controller.daftarAlatTersedia;
    final idAwal = widget.initialAlatId;
    if (idAwal != null && tersedia.any((alat) => alat.id == idAwal)) {
      _alatId = idAwal.toString();
    }
  }

  @override
  void dispose() {
    _namaPemohonController.dispose();
    _tanggalController.dispose();
    _durasiController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final hariIni = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: hariIni,
      firstDate: hariIni,
      lastDate: hariIni.add(const Duration(days: 180)),
    );
    if (hasil != null && mounted) {
      _tanggalController.text = formatTanggalIndonesia(hasil);
    }
  }

  Future<void> _simpanPengajuan() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final parsedAlatId = int.tryParse(_alatId ?? '');
    final alat =
        parsedAlatId == null ? null : widget.controller.cariAlatById(parsedAlatId);
    if (alat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih alat laboratorium yang tersedia.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final pengajuanBaru = DataPengajuan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: 1,
      alatId: alat.id,
      namaAlat: alat.namaAlat,
      namaPemohon: _namaPemohonController.text.trim(),
      emailPemohon: '-',
      tanggalPinjam: _tanggalController.text.trim(),
      durasiJam: int.parse(_durasiController.text.trim()),
      keperluan: _keperluanController.text.trim(),
      status: StatusPengajuan.menunggu,
    );

    try {
      final tersimpan = await widget.controller.tambahPengajuan(pengajuanBaru);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pengajuan "${tersimpan.namaAlat}" berhasil dikirim (Status: Menunggu).',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.of(context).pop(tersimpan);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final alatTersedia = widget.controller.daftarAlatTersedia;

    return Scaffold(
      appBar: AppBar(title: const Text('Form Pengajuan Peminjaman')),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final mengirim = widget.controller.sedangMengirim;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: [
                    TextFormField(
                      controller: _namaPemohonController,
                      enabled: !mengirim,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nama Pemohon',
                        hintText: 'Contoh: Raka Pratama',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: validasiNamaPemohon,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    // FormField + DropdownButton menjaga kompatibilitas lintas versi Flutter 3.x
                    FormField<String>(
                      initialValue: _alatId,
                      validator: validasiAlatId,
                      builder: (fieldState) {
                        return InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Alat Laboratorium (Tersedia)',
                            prefixIcon: const Icon(Icons.devices_outlined),
                            errorText: fieldState.errorText,
                            enabled: !mengirim,
                          ),
                          isEmpty: _alatId == null,
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              isDense: true,
                              value: _alatId,
                              hint: const Text('Pilih alat yang tersedia'),
                              items: alatTersedia
                                  .map(
                                    (alat) => DropdownMenuItem<String>(
                                      value: alat.id.toString(),
                                      child: Text(
                                        '${alat.namaAlat} (${alat.kategori})',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: mengirim
                                  ? null
                                  : (nilai) {
                                      setState(() {
                                        _alatId = nilai;
                                      });
                                      fieldState.didChange(nilai);
                                    },
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _tanggalController,
                      enabled: !mengirim,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Tanggal Peminjaman',
                        hintText: 'Contoh: 30 Desember 2026',
                        prefixIcon: const Icon(Icons.calendar_today_outlined),
                        suffixIcon: IconButton(
                          tooltip: 'Pilih tanggal dari kalender',
                          onPressed: mengirim ? null : _pilihTanggal,
                          icon: const Icon(Icons.date_range_outlined),
                        ),
                      ),
                      validator: validasiTanggal,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _durasiController,
                      enabled: !mengirim,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Durasi Peminjaman (Jam)',
                        hintText: 'Contoh: 2',
                        prefixIcon: Icon(Icons.timer_outlined),
                      ),
                      validator: validasiDurasi,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      controller: _keperluanController,
                      enabled: !mengirim,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Keperluan Peminjaman',
                        hintText: 'Contoh: Praktikum Pemrograman Aplikasi Bergerak',
                        prefixIcon: Icon(Icons.description_outlined),
                      ),
                      validator: validasiKeperluan,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: mengirim ? null : _simpanPengajuan,
                      icon: mengirim
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.send_outlined),
                      label: Text(
                        mengirim ? 'Mengirim Pengajuan...' : 'Kirim Pengajuan',
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed:
                          mengirim ? null : () => Navigator.of(context).pop(),
                      child: const Text('Batal'),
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