import 'package:flutter/material.dart';

import '../../screens/halaman_detail_alat.dart';
import '../../screens/halaman_detail_pengajuan.dart';
import '../../screens/halaman_form_pengajuan.dart';
import '../../screens/halaman_utama.dart';
import '../../services/labkit_api_service.dart';
import '../../state/labkit_controller.dart';
import '../../theme/labkit_theme.dart';
import '../../widgets/state_views.dart';

void main() {
  runApp(const LabKitApp());
}

class LabKitApp extends StatefulWidget {
  const LabKitApp({
    super.key,
    this.dataSource,
    this.autoMuatData = true,
  });

  final LabKitDataSource? dataSource;
  final bool autoMuatData;

  @override
  State<LabKitApp> createState() => _LabKitAppState();
}

class _LabKitAppState extends State<LabKitApp> {
  late final LabKitController _controller;

  @override
  void initState() {
    super.initState();
    _controller = LabKitController(
      dataSource: widget.dataSource ?? LabKitApiService(),
    );
    if (widget.autoMuatData) {
      _controller.muatDataPengajuan();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Route<dynamic> _bangunRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute<void>(
          builder: (_) => HalamanUtama(controller: _controller),
          settings: settings,
        );
      case '/detail-alat':
        final args = settings.arguments;
        if (args is int) {
          return MaterialPageRoute<void>(
            builder: (_) => HalamanDetailAlat(
              controller: _controller,
              alatId: args,
            ),
            settings: settings,
          );
        }
        return _routeTidakDitemukan(
          settings,
          'Data alat tidak ditemukan untuk dibuka.',
        );
      case '/detail-pengajuan':
        final args = settings.arguments;
        if (args is String) {
          return MaterialPageRoute<void>(
            builder: (_) => HalamanDetailPengajuan(
              controller: _controller,
              pengajuanId: args,
            ),
            settings: settings,
          );
        }
        return _routeTidakDitemukan(
          settings,
          'Data pengajuan tidak ditemukan untuk dibuka.',
        );
      case '/form-pengajuan':
        final args = settings.arguments;
        return MaterialPageRoute<void>(
          builder: (_) => HalamanFormPengajuan(
            controller: _controller,
            initialAlatId: args is int ? args : null,
          ),
          settings: settings,
        );
      default:
        return _routeTidakDitemukan(
          settings,
          'Halaman "${settings.name ?? '-'}" tidak tersedia.',
        );
    }
  }

  MaterialPageRoute<void> _routeTidakDitemukan(
    RouteSettings settings,
    String pesan,
  ) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('Halaman Tidak Ditemukan')),
        body: TampilanKosong(
          ikon: Icons.error_outline,
          judul: 'Navigasi tidak valid',
          deskripsi: pesan,
          labelAksi: 'Kembali',
          onAksi: () => Navigator.of(context).maybePop(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabKit Mobile',
      debugShowCheckedModeBanner: false,
      theme: LabKitTheme.light(),
      initialRoute: '/',
      onGenerateRoute: _bangunRoute,
    );
  }
}