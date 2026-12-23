
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'services/layanan-gambar.dart';

class HalamanGambar extends StatefulWidget {
  const HalamanGambar({super.key});

  @override
  State<HalamanGambar> createState() => _HalamanGambarState();
}

class _HalamanGambarState extends State<HalamanGambar> {
  final LayananGambar _layananGambar = LayananGambar();

  XFile? _gambarTerpilih;
  bool _sedangMemuat = false;
  String? _pesanError;

  Future<void> _pilihGambar(bool dariKamera) async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final XFile? hasil = dariKamera
          ? await _layananGambar.ambilDariKamera()
          : await _layananGambar.ambilDariGaleri();

      if (!mounted) return;

      setState(() {
        if (hasil != null) {
          _gambarTerpilih = hasil;
        }
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _pesanError = e.toString();
        _sedangMemuat = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foto Sampul Buku'),
        backgroundColor: const Color(0xFF173B67),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Tambahkan Foto Sampul Buku',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pilih foto sampul buku melalui kamera atau galeri perangkat.',
            ),
            const SizedBox(height: 24),

            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: _gambarTerpilih != null
                  ? FutureBuilder<Uint8List>(
                      future: _gambarTerpilih!.readAsBytes(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (snapshot.hasError || !snapshot.hasData) {
                          return const Center(
                            child: Text('Gagal menampilkan gambar'),
                          );
                        }

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            snapshot.data!,
                            fit: BoxFit.contain,
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_outlined,
                            size: 65,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text('Belum ada foto dipilih'),
                        ],
                      ),
                    ),
            ),

            const SizedBox(height: 20),

            if (_sedangMemuat)
              const Center(child: CircularProgressIndicator())
            else ...[
              ElevatedButton.icon(
                onPressed: () => _pilihGambar(true),
                icon: const Icon(Icons.camera_alt),
                label: const Text('Ambil dari Kamera'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _pilihGambar(false),
                icon: const Icon(Icons.photo_library),
                label: const Text('Pilih dari Galeri'),
              ),
            ],

            if (_pesanError != null) ...[
              const SizedBox(height: 16),
              Text(
                _pesanError!,
                style: const TextStyle(color: Colors.red),
              ),
              TextButton(
                onPressed: () => _pilihGambar(false),
                child: const Text('Coba Lagi'),
              ),
            ],

            const SizedBox(height: 12),

            if (_gambarTerpilih != null)
              Text(
                'Foto berhasil dipilih: ${_gambarTerpilih!.name}',
                style: const TextStyle(color: Colors.green),
              ),
          ],
        ),
      ),
    );
  }
}
