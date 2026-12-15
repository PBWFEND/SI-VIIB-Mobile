import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/foto_service.dart';

void main() => runApp(const AplikasiCatatan());

class AplikasiCatatan extends StatelessWidget {
  const AplikasiCatatan({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'APK Catatan - Lampiran Foto',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
      useMaterial3: true,
    ),
    home: const HalamanLampiranFoto(),
  );
}

class HalamanLampiranFoto extends StatefulWidget {
  const HalamanLampiranFoto({super.key});
  @override
  State<HalamanLampiranFoto> createState() => _HalamanLampiranFotoState();
}

class _HalamanLampiranFotoState extends State<HalamanLampiranFoto> {
  final FotoService _service = FotoService();
  XFile? _foto;
  bool _loading = false;
  String _status = 'Belum ada foto yang dilampirkan.';
  String? _error;

  Future<void> _proses({required bool kamera}) async {
    if (_loading) return;
    final fotoLama = _foto;
    final statusLama = _status;
    setState(() { _loading = true; _error = null; });

    try {
      final hasil = kamera
          ? await _service.ambilDariKamera()
          : await _service.pilihDariGaleri();

      if (!mounted) return;
      if (hasil == null) {
        setState(() {
          _foto = fotoLama;
          _status = statusLama;
          _loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Aksi dibatalkan. Foto sebelumnya dipertahankan.')),
        );
        return;
      }

      // Membaca bytes sekaligus memastikan file/hasil dapat diakses.
      await hasil.readAsBytes();
      if (!mounted) return;
      setState(() {
        _foto = hasil;
        _status = kamera ? 'Foto berhasil diambil dari kamera.' : 'Foto berhasil dipilih dari galeri.';
        _loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto berhasil dilampirkan.')),
      );
    } catch (e) {
      if (!mounted) return;
      final detail = e.toString();
      final lower = detail.toLowerCase();
      final pesan = lower.contains('permission') || lower.contains('denied')
          ? 'Izin kamera/galeri ditolak. Periksa pengaturan izin aplikasi atau browser. Detail: $detail'
          : 'Fitur foto mengalami error. Periksa dukungan perangkat lalu coba lagi. Detail: $detail';
      setState(() {
        _foto = fotoLama;
        _status = statusLama;
        _error = pesan;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final foto = _foto;
    return Scaffold(
      appBar: AppBar(
        title: const Text('APK Catatan - Lampiran Foto'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Lampiran Foto Catatan', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              const Text('Tambahkan foto dokumentasi, bukti tugas, atau pengumuman pada catatan.'),
              const SizedBox(height: 16),
              if (_loading) const Center(child: Column(children: [
                CircularProgressIndicator(), SizedBox(height: 8), Text('Memproses foto...')
              ])) else Row(children: [
                Expanded(child: FilledButton.icon(
                  onPressed: () => _proses(kamera: true),
                  icon: const Icon(Icons.camera_alt), label: const Text('Kamera'),
                )),
                const SizedBox(width: 8),
                Expanded(child: OutlinedButton.icon(
                  onPressed: () => _proses(kamera: false),
                  icon: const Icon(Icons.photo_library), label: const Text('Galeri'),
                )),
              ]),
              const SizedBox(height: 12),
              Text(_status),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                TextButton.icon(
                  onPressed: _loading ? null : () => _proses(kamera: false),
                  icon: const Icon(Icons.refresh), label: const Text('Coba Lagi'),
                ),
              ],
            ]),
          )),
          const SizedBox(height: 12),
          Text('Pratinjau Lampiran', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (foto == null)
            Container(
              height: 220,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.image_outlined, size: 56), Text('Belum ada foto'),
              ]),
            )
          else
            FutureBuilder<List<int>>(
              future: foto.readAsBytes(),
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const SizedBox(height: 220, child: Center(child: CircularProgressIndicator()));
                }
                if (snapshot.hasError || !snapshot.hasData) {
                  return const SizedBox(height: 180, child: Center(child: Text('Pratinjau tidak tersedia.')));
                }
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    snapshot.data!,
                    height: 280, width: double.infinity, fit: BoxFit.cover,
                  ),
                );
              },
            ),
          if (foto != null) ...[
            const SizedBox(height: 8),
            Text('Nama file: ${foto.name}'),
            TextButton.icon(
              onPressed: _loading ? null : () => setState(() {
                _foto = null; _status = 'Lampiran foto dihapus.'; _error = null;
              }),
              icon: const Icon(Icons.delete_outline), label: const Text('Hapus Lampiran'),
            ),
          ],
          const SizedBox(height: 12),
          const Text(
            'Contoh ini menampilkan lampiran selama halaman aktif. Foto belum disimpan permanen ke database atau backend.',
            style: TextStyle(fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}
