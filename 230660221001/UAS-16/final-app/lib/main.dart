import 'package:flutter/material.dart';

import 'pages/daftar_pesanan_page.dart';

void main() {
  runApp(const MyApp());
}

/// Aplikasi utama Sistem Penjualan Beras Pabrik BSM.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Candidate Release BSM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HalamanDaftarPesanan(),
    );
  }
}
