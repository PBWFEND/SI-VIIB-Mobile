# Tabel Aturan Validasi Input — Tugas 12

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Domain Sistem Informasi** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Pemetaan Validasi Client dan Pemeriksaan Server

| Input | Aturan Validasi Client (Flutter) | Pemeriksaan Otoritatif Server (API) | Pesan Error yang Ditampilkan |
| :--- | :--- | :--- | :--- |
| **1. Nama Pemesan** (`namaPemesan`) | Tidak boleh kosong setelah `trim()`; panjang minimal `3` karakter dan maksimal `60` karakter; hanya boleh huruf, spasi, titik, koma, tanda hubung, atau tanda petik (`PesananValidator.validasiNamaPemesan`). | Memastikan tipe data `String`, melakukan *sanitization* karakter berbahaya untuk mencegah XSS/SQL Injection, dan memastikan panjang kolom sesuai skema basis data (`VARCHAR(60)`). | • *"Nama pemesan wajib diisi."*<br>• *"Nama pemesan minimal 3 karakter."*<br>• *"Nama pemesan maksimal 60 karakter."*<br>• *"Nama hanya boleh berisi huruf, spasi, titik, atau tanda petik."* |
| **2. Nomor WhatsApp** (`nomorWhatsApp`) | Menghapus spasi/tanda hubung, wajib diisi, dan harus diawali `08`, `628`, atau `+628` dengan total `10–15` digit angka (`PesananValidator.validasiNomorWhatsApp`). | Memvalidasi format E.164/nomor nasional Indonesia, memeriksa apakah nomor tidak masuk daftar blokir (*blacklist* pesanan fiktif), dan menormalisasi awalan menjadi `628...`. | • *"Nomor WhatsApp wajib diisi untuk konfirmasi pesanan."*<br>• *"Format nomor WhatsApp tidak valid (contoh: 081234567890)."* |
| **3. Email Konfirmasi** (`emailPelanggan`) | Tidak boleh kosong setelah `trim()`, maksimal `100` karakter, dan harus sesuai pola dasar `nama@domain.ekstensi` (`PesananValidator.validasiEmail`). | Memeriksa kepatuhan RFC 5322, validasi record MX domain jika diperlukan, dan memastikan akun pelanggan berstatus aktif sebelum mengirim bukti transaksi. | • *"Email konfirmasi struk wajib diisi."*<br>• *"Alamat email maksimal 100 karakter."*<br>• *"Format email tidak valid (contoh: pelanggan@email.com)."* |
| **4. Jumlah Porsi** (`jumlahPorsi`) | Tidak boleh kosong, harus dapat diurai sebagai bilangan bulat (`int.tryParse`), serta berada pada rentang `1` sampai `50` porsi per pesanan (`PesananValidator.validasiJumlahPorsi`). | Memverifikasi tipe integer positif (`>= 1`), memeriksa ketersediaan stok bahan baku dimsum harian di dapur, dan menghitung ulang total tagihan di server agar tidak dimanipulasi dari client. | • *"Jumlah porsi wajib diisi."*<br>• *"Jumlah porsi harus berupa bilangan bulat."*<br>• *"Jumlah porsi harus antara 1 sampai 50 porsi."* |
| **5. Tanggal Pengantaran** (`tanggalPengantaran`) | Wajib format `YYYY-MM-DD`, merupakan tanggal kalender nyata (menolak tanggal tidak sah seperti `2026-02-30`), tidak boleh sebelum hari ini, dan maksimal `14` hari ke depan (`PesananValidator.validasiTanggalPengantaran`). | Mencocokkan tanggal terhadap zona waktu server (`Asia/Jakarta`), memastikan hari tersebut bukan hari libur operasional toko, dan memeriksa kuota slot pengantaran harian. | • *"Tanggal pengantaran wajib diisi."*<br>• *"Gunakan format tanggal YYYY-MM-DD (contoh: 2026-12-10)."*<br>• *"Tanggal pada kalender tidak valid."*<br>• *"Tanggal pengantaran tidak boleh di masa lalu."*<br>• *"Pemesanan maksimal 14 hari ke depan."* |
| **6. File Bukti Pembayaran** (`lampiranBuktiBayar`) | Wajib dipilih; ekstensi berkas harus `.jpg`, `.jpeg`, `.png`, atau `.webp`; ukuran berkas lebih dari `0` byte dan maksimal `5 MB` (`PesananValidator.validasiLampiranFoto`). | Memeriksa *MIME type* dan *magic bytes* file yang diunggah (bukan hanya ekstensi nama file), memindai ukuran maksimal di gateway server, dan menyimpan file di object storage terisolasi. | • *"Lampiran foto bukti pembayaran wajib dipilih."*<br>• *"Format berkas harus JPG, JPEG, PNG, atau WEBP."*<br>• *"Ukuran foto maksimal 5 MB."* |