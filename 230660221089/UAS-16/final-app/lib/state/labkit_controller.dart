import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../../../../models/data_alat.dart';
import '../../../../models/data_pengajuan.dart';
import '../../../../models/status_pengajuan.dart';
import '../../../../services/labkit_api_service.dart';

class LabKitController extends ChangeNotifier {
  LabKitController({required LabKitDataSource dataSource})
      : _dataSource = dataSource;

  final LabKitDataSource _dataSource;
  final List<DataAlat> _daftarAlat = List<DataAlat>.from(DataAlat.katalogBawaan);
  List<DataPengajuan> _daftarPengajuan = [];

  bool _sedangMemuat = false;
  bool _sedangMengirim = false;
  String? _pesanError;
  StatusPengajuan? _filterStatus;
  StatusAlat? _filterStatusAlat;
  String _kataKunciKatalog = '';

  bool get sedangMemuat => _sedangMemuat;
  bool get sedangMengirim => _sedangMengirim;
  String? get pesanError => _pesanError;
  StatusPengajuan? get filterStatus => _filterStatus;
  StatusAlat? get filterStatusAlat => _filterStatusAlat;
  String get kataKunciKatalog => _kataKunciKatalog;

  UnmodifiableListView<DataAlat> get semuaAlat =>
      UnmodifiableListView(_daftarAlat);

  List<DataAlat> get daftarAlatTersedia => _daftarAlat
      .where((alat) => alat.status == StatusAlat.tersedia)
      .toList();

  List<DataAlat> get daftarAlatTersaring {
    final query = _kataKunciKatalog.trim().toLowerCase();
    return _daftarAlat.where((alat) {
      final cocokStatus =
          _filterStatusAlat == null || alat.status == _filterStatusAlat;
      final cocokKata = query.isEmpty ||
          alat.namaAlat.toLowerCase().contains(query) ||
          alat.kategori.toLowerCase().contains(query);
      return cocokStatus && cocokKata;
    }).toList();
  }

  UnmodifiableListView<DataPengajuan> get semuaPengajuan =>
      UnmodifiableListView(_daftarPengajuan);

  List<DataPengajuan> get daftarPengajuanTersaring {
    if (_filterStatus == null) {
      return List<DataPengajuan>.from(_daftarPengajuan);
    }
    return _daftarPengajuan
        .where((item) => item.status == _filterStatus)
        .toList();
  }

  int hitungStatus(StatusPengajuan status) {
    return _daftarPengajuan.where((item) => item.status == status).length;
  }

  DataAlat? cariAlatById(int id) {
    for (final alat in _daftarAlat) {
      if (alat.id == id) return alat;
    }
    return null;
  }

  DataPengajuan? cariPengajuanById(String id) {
    for (final item in _daftarPengajuan) {
      if (item.id == id) return item;
    }
    return null;
  }

  Future<void> muatDataPengajuan() async {
    _sedangMemuat = true;
    _pesanError = null;
    notifyListeners();

    try {
      _daftarPengajuan = await _dataSource.ambilDaftarPengajuanTerintegrasi();
      _pesanError = null;
    } catch (e) {
      _pesanError = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _sedangMemuat = false;
      notifyListeners();
    }
  }

  Future<DataPengajuan> tambahPengajuan(DataPengajuan pengajuanBaru) async {
    _sedangMengirim = true;
    notifyListeners();

    try {
      final hasil = await _dataSource.kirimPengajuanBaru(pengajuanBaru);
      _daftarPengajuan = [hasil, ..._daftarPengajuan];
      _pesanError = null;
      return hasil;
    } finally {
      _sedangMengirim = false;
      notifyListeners();
    }
  }

  bool ubahStatusPengajuan(
    String id,
    StatusPengajuan statusBaru, {
    String? catatanLaboran,
  }) {
    final index = _daftarPengajuan.indexWhere((item) => item.id == id);
    if (index == -1) return false;

    final diperbarui = List<DataPengajuan>.from(_daftarPengajuan);
    diperbarui[index] = diperbarui[index].copyWith(
      status: statusBaru,
      catatanLaboran: catatanLaboran,
    );
    _daftarPengajuan = diperbarui;
    notifyListeners();
    return true;
  }

  bool hapusPengajuan(String id) {
    final sebelum = _daftarPengajuan.length;
    final diperbarui = _daftarPengajuan.where((item) => item.id != id).toList();
    if (diperbarui.length == sebelum) return false;

    _daftarPengajuan = diperbarui;
    notifyListeners();
    return true;
  }

  void aturFilterStatus(StatusPengajuan? status) {
    _filterStatus = status;
    notifyListeners();
  }

  void resetFilterPengajuan() {
    _filterStatus = null;
    notifyListeners();
  }

  void aturKataKunciKatalog(String kataKunci) {
    _kataKunciKatalog = kataKunci;
    notifyListeners();
  }

  void aturFilterStatusAlat(StatusAlat? status) {
    _filterStatusAlat = status;
    notifyListeners();
  }

  void resetFilterKatalog() {
    _kataKunciKatalog = '';
    _filterStatusAlat = null;
    notifyListeners();
  }
}