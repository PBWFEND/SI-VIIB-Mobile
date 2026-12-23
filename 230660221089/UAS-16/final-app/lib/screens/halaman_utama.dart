import 'package:flutter/material.dart';

import '../../../../state/labkit_controller.dart';
import '../../../../theme/labkit_theme.dart';
import 'halaman_katalog.dart';
import 'halaman_pengajuan.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({
    super.key,
    required this.controller,
  });

  final LabKitController controller;

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _indeksTab = 0;

  void _bukaFormPengajuan() {
    Navigator.of(context).pushNamed('/form-pengajuan');
  }

  @override
  Widget build(BuildContext context) {
    final halaman = _indeksTab == 0
        ? HalamanKatalog(controller: widget.controller)
        : HalamanPengajuan(controller: widget.controller);

    final judul = _indeksTab == 0
        ? 'LabKit Mobile — Katalog Alat'
        : 'LabKit Mobile — Daftar Pengajuan';

    return LayoutBuilder(
      builder: (context, constraints) {
        final layarLebar =
            constraints.maxWidth >= AppSpacing.breakpointDuaKolom;

        return Scaffold(
          appBar: AppBar(
            title: Text(judul),
            actions: [
              if (_indeksTab == 1)
                ListenableBuilder(
                  listenable: widget.controller,
                  builder: (context, _) {
                    return IconButton(
                      tooltip: 'Muat ulang daftar pengajuan',
                      onPressed: widget.controller.sedangMemuat
                          ? null
                          : widget.controller.muatDataPengajuan,
                      icon: const Icon(Icons.refresh),
                    );
                  },
                ),
            ],
          ),
          body: layarLebar
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _indeksTab,
                      onDestinationSelected: (index) {
                        setState(() {
                          _indeksTab = index;
                        });
                      },
                      labelType: NavigationRailLabelType.all,
                      destinations: const [
                        NavigationRailDestination(
                          icon: Icon(Icons.inventory_2_outlined),
                          selectedIcon: Icon(Icons.inventory_2),
                          label: Text('Katalog'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.assignment_outlined),
                          selectedIcon: Icon(Icons.assignment),
                          label: Text('Pengajuan'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: halaman),
                  ],
                )
              : halaman,
          bottomNavigationBar: layarLebar
              ? null
              : NavigationBar(
                  selectedIndex: _indeksTab,
                  onDestinationSelected: (index) {
                    setState(() {
                      _indeksTab = index;
                    });
                  },
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.inventory_2_outlined),
                      selectedIcon: Icon(Icons.inventory_2),
                      label: 'Katalog',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.assignment_outlined),
                      selectedIcon: Icon(Icons.assignment),
                      label: 'Pengajuan',
                    ),
                  ],
                ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _bukaFormPengajuan,
            icon: const Icon(Icons.add),
            label: const Text('Ajukan Pinjam'),
          ),
        );
      },
    );
  }
}