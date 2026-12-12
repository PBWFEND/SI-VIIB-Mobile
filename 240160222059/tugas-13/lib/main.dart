// Bantuan: Gemini — halaman pemesanan Generasi Coffee dengan perbaikan BUG-01 (anti double-submit) & BUG-02 (hapus by ID)
// Nama  : Gilang Nugraha Priyadi
// NPM   : 240160222059
// Kelas : SI-VIIB

import 'package:flutter/material.dart';
import 'validators/pesanan_validator.dart';

void main() {
  runApp(const GenerasiCoffeeTestingApp());
}

// Alias agar test bawaan tetap kompatibel
class MyApp extends GenerasiCoffeeTestingApp {
  const MyApp({super.key});
}

class ItemPesananCoffee {
  const ItemPesananCoffee({
    required this.id,
    required this.namaPelanggan,
    required this.email,
    required this.menu,
    required this.jumlahCup,
  });

  final int id;
  final String namaPelanggan;
  final String email;
  final String menu;
  final int jumlahCup;
}

class GenerasiCoffeeTestingApp extends StatelessWidget {
  const GenerasiCoffeeTestingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generasi Coffee — Testing & Debugging',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const HalamanPemesananTeruji(),
    );
  }
}

class HalamanPemesananTeruji extends StatefulWidget {
  const HalamanPemesananTeruji({super.key});

  @override
  State<HalamanPemesananTeruji> createState() => _HalamanPemesananTerujiState();
}

class _HalamanPemesananTerujiState extends State<HalamanPemesananTeruji> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController(
    text: '1',
  );

  String _menuTerpilih = 'Kopi Susu Gula Aren Generasi';
  bool _sedangMenyimpan = false;
  int _nomorUrutId = 1;
  final List<ItemPesananCoffee> _daftarPesanan = [];

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  Future<void> _simpanPesanan() async {
    // Guard anti-double-submit (Perbaikan BUG-01)
    if (_sedangMenyimpan) return;

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _sedangMenyimpan = true;
    });

    // Simulasi latensi penyimpanan asynchronous ke backend (300 ms)
    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    final ItemPesananCoffee pesananBaru = ItemPesananCoffee(
      id: _nomorUrutId++,
      namaPelanggan: _namaController.text.trim(),
      email: _emailController.text.trim(),
      menu: _menuTerpilih,
      jumlahCup: int.parse(_jumlahController.text.trim()),
    );

    setState(() {
      _daftarPesanan.add(pesananBaru);
      _sedangMenyimpan = false;
      _namaController.clear();
      _emailController.clear();
      _jumlahController.text = '1';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan #${pesananBaru.id} atas nama ${pesananBaru.namaPelanggan} tersimpan.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Perbaikan BUG-02: Menghapus berdasarkan ID unik, bukan indeks list
  void _hapusPesananById(int idPesanan) {
    setState(() {
      _daftarPesanan.removeWhere(
        (ItemPesananCoffee item) => item.id == idPesanan,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skemaWarna = Theme.of(context).colorScheme;
    final TextTheme gayaTeks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Generasi Coffee — Order Teruji'),
        backgroundColor: skemaWarna.primaryContainer,
        foregroundColor: skemaWarna.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    key: const Key('field_nama'),
                    controller: _namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pelanggan',
                      border: OutlineInputBorder(),
                    ),
                    validator: PesananValidator.validasiNamaPelanggan,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    key: const Key('field_email'),
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email Struk',
                      border: OutlineInputBorder(),
                    ),
                    validator: PesananValidator.validasiEmailStruk,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: DropdownButtonFormField<String>(
                          key: const Key('dropdown_menu'),
                          initialValue: _menuTerpilih,
                          decoration: const InputDecoration(
                            labelText: 'Menu Kopi',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Kopi Susu Gula Aren Generasi',
                              child: Text('Kopi Susu Gula Aren'),
                            ),
                            DropdownMenuItem(
                              value: 'Americano Arabica Gayo',
                              child: Text('Americano Gayo'),
                            ),
                            DropdownMenuItem(
                              value: 'Caramel Macchiato',
                              child: Text('Caramel Macchiato'),
                            ),
                          ],
                          onChanged: (String? nilai) {
                            if (nilai != null) {
                              setState(() => _menuTerpilih = nilai);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          key: const Key('field_jumlah'),
                          controller: _jumlahController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Cup',
                            border: OutlineInputBorder(),
                          ),
                          validator: PesananValidator.validasiJumlahCup,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    key: const Key('btn_simpan'),
                    onPressed: _sedangMenyimpan ? null : _simpanPesanan,
                    icon: const Icon(Icons.save_rounded),
                    label: Text(
                      _sedangMenyimpan ? 'Menyimpan...' : 'Simpan Pesanan',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Daftar Antrean Pesanan (${_daftarPesanan.length})',
              style: gayaTeks.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _daftarPesanan.isEmpty
                  ? const Center(
                      child: Text('Belum ada antrean pesanan saat ini.'),
                    )
                  : ListView.builder(
                      itemCount: _daftarPesanan.length,
                      itemBuilder: (context, index) {
                        final ItemPesananCoffee item = _daftarPesanan[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text('#${item.id}')),
                            title: Text(
                              '${item.namaPelanggan} • ${item.jumlahCup}x',
                            ),
                            subtitle: Text('${item.menu} (${item.email})'),
                            trailing: IconButton(
                              key: Key('btn_hapus_${item.id}'),
                              tooltip: 'Hapus Pesanan',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _hapusPesananById(item.id),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}