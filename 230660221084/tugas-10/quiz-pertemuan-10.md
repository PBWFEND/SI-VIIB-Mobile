# Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

| Identitas | Keterangan |
| :--- | :--- |
| **Nama Mahasiswa** | Aisyah Triwulandari |
| **NPM / NIM** | 230660221084 |
| **Kelas** | SI-VIIB |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak (Pertemuan 10 — CPMK-3) |
| **Domain Project** | Usaha Mikro Dimsum Mentai (**Kumo Mentai**) |

---

## Soal 1 — Integrasi Data

**Pengertian Integrasi Data pada Aplikasi Mobile:**
Integrasi data adalah proses menghubungkan, mengambil, dan menggabungkan data dari dua atau lebih sumber endpoint REST API yang terpisah ke dalam satu kesatuan model tampilan yang utuh agar aplikasi dapat menyajikan informasi proses bisnis secara lengkap kepada pengguna tanpa menampilkan data mentah yang terpecah-pecah.

**Contoh pada Proses Bisnis Sistem Informasi (Project Kumo Mentai):**
Pada aplikasi **Kumo Mentai**, satu kartu transaksi pesanan di layar dapur tidak cukup hanya menampilkan kode angka ID pelanggan atau ID menu. Aplikasi mengintegrasikan tiga sumber endpoint: endpoint `/users` untuk mengambil nama dan alamat pelanggan, endpoint `/albums` untuk mengambil nama paket dimsum mentai beserta harga satuan per porsi, dan endpoint `/posts` untuk mengambil catatan jumlah porsi serta status produksi dapur.

**Identifier Penghubung Data:**
* **`userId`** pada model transaksi pesanan (`DataPesananMentai`) dihubungkan dengan **`id`** pada model pelanggan (`DataPelanggan`).
* **`menuId`** pada model transaksi pesanan (`DataPesananMentai`) dihubungkan dengan **`id`** pada model katalog menu (`DataMenuMentai`).

---

## Soal 2 — `Future.wait`

**Kapan `Future.wait` Digunakan:**
`Future.wait` digunakan ketika aplikasi perlu menjalankan beberapa operasi *asynchronous* (seperti pemanggilan beberapa endpoint REST API) **yang tidak saling bergantung satu sama lain** secara bersamaan (paralel). Pada project **Kumo Mentai**, pemanggilan `ambilDaftarPelanggan()`, `ambilDaftarMenu()`, dan `ambilDaftarPesananMentah()` dijalankan menggunakan `Future.wait` karena ketiga endpoint tersebut dapat dipanggil serentak tanpa menunggu hasil satu sama lain, sehingga total waktu muat halaman menjadi jauh lebih cepat (setara durasi request paling lambat, bukan akumulasi waktu ketiganya).

**Kondisi yang Mengharuskan Request Dijalankan Secara Berurutan (*Sequential*):**
Request wajib dijalankan secara berurutan menggunakan `await` satu per satu apabila **parameter atau identifier pada request kedua bergantung pada nilai keluaran yang baru diperoleh dari response request pertama**. Contohnya pada proses bisnis Kumo Mentai: aplikasi harus menjalankan `POST /login` terlebih dahulu untuk memperoleh `userId` atau token autentikasi pengguna yang sedang masuk, baru kemudian menjalankan `GET /orders?userId={id}` menggunakan `userId` hasil response pertama tersebut.

---

## Soal 3 — Model dan `fromJson`

**Field yang Dibutuhkan Model `DataPesananMentai` untuk Menghubungkan Pengguna dan Pengajuan/Pesanan:**
1. **`id` (`int`):** Primary key unik untuk mengidentifikasi setiap transaksi pesanan.
2. **`userId` (`int`):** Foreign key / identifier yang menghubungkan transaksi pesanan dengan data pelanggan (`DataPelanggan.id`).
3. **`menuId` (`int`):** Foreign key / identifier yang menghubungkan transaksi pesanan dengan data paket menu dimsum mentai (`DataMenuMentai.id`).
4. **`jumlahPorsi` (`int`):** Menyimpan kuantitas pesanan yang diperlukan untuk menghitung total harga transaksi.
5. **`status` (`StatusPesanan`):** Menyimpan tahapan status proses bisnis pesanan (*menunggu*, *diproses*, *siap*, *selesai*).

**Cara `fromJson` Menangani Field yang Tidak Tersedia pada Response:**
Di dalam factory constructor `fromJson(Map<String, dynamic> json)`, setiap nilai dari `Map` diambil menggunakan **nullable type casting** (seperti `as String?` atau `(json['id'] as num?)?.toInt()`) yang dipadukan dengan **operator *null-coalescing* (`??`)** untuk memberikan nilai bawaan (*default value*). Apabila server tidak mengirimkan key tertentu atau nilainya `null`, aplikasi otomatis mengisi nilai fallback yang aman (misalnya `0`, `1`, atau `'Menunggu Konfirmasi'`) sehingga mencegah error *runtime* `TypeError: type 'Null' is not a subtype of type ...`.

---

## Soal 4 — Service Layer

**Perbandingan Tanggung Jawab Service Layer vs Widget:**
* **Service Layer (`IntegrasiKumoMentaiService`):** Bertanggung jawab penuh atas komunikasi jaringan (`http.get`), pengaturan batas waktu (`timeout`), penanganan pengecualian (`try-catch`), penguraian teks JSON (`jsonDecode`) menjadi model Dart, penggabungan data lintas endpoint berdasarkan identifier, serta penerapan aturan proses bisnis (seperti perhitungan total tagihan dan transisi status pesanan).
* **Widget (`HalamanIntegrasiPesanan`):** Hanya bertanggung jawab menerima objek model Dart yang sudah matang dari service, menyimpannya ke dalam variabel `State` melalui `setState`, merender elemen antarmuka pengguna sesuai status halaman, dan meneruskan aksi interaksi pengguna (seperti menekan tombol muat ulang atau ubah status).

**Mengapa Penggabungan Data Tidak Boleh Ditulis Langsung di dalam Widget:**
1. **Melanggar Prinsip Pemisahan Tanggung Jawab (*Separation of Concerns*):** Kode widget menjadi terlalu panjang, rumit, dan sulit dibaca karena mencampurkan kode tata letak UI dengan logika jaringan dan manipulasi JSON.
2. **Risiko Pemanggilan Ulang Tidak Terkendali:** Jika logika request atau penggabungan data diletakkan di dalam metode `build()`, setiap kali widget dirender ulang (misalnya saat menggulir layar atau mengubah filter), aplikasi akan melakukan pemanggilan HTTP berulang kali secara boros.
3. **Sulit Digunakan Ulang dan Diuji:** Logika penggabungan data yang terikat pada widget tidak dapat dipanggil oleh halaman lain dan sulit diuji secara terpisah tanpa merender antarmuka.

---

## Soal 5 — Status Halaman

**Empat State yang Perlu Ditangani Halaman Integrasi Data:**
1. **State Loading (`_sedangMemuat == true`):** Ditampilkan saat proses `Future.wait` sedang mengambil data dari server, diwujudkan dengan indikator `CircularProgressIndicator` agar pengguna mengetahui sistem sedang memproses permintaan.
2. **State Sukses / Data Tersedia:** Ditampilkan ketika request berhasil (`HTTP 200 OK`) dan daftar hasil integrasi memiliki minimal satu item, dirender menggunakan `ListView.builder`.
3. **State Data Kosong (*Empty State*):** Ditampilkan ketika request ke server berhasil tanpa gangguan teknis, tetapi jumlah data yang sesuai dengan kriteria atau filter bernilai nol (`isEmpty`).
4. **State Error (`_pesanError != null`):** Ditampilkan ketika terjadi kegagalan komunikasi jaringan, *timeout*, atau kode status HTTP error (`404`/`500`), disertai pesan penyebab yang ramah pengguna dan tombol **"Coba Lagi"**.

**Mengapa Kondisi Data Kosong Perlu Dibedakan dari Kondisi Error:**
Secara teknis dan pengalaman pengguna, kedua kondisi tersebut memiliki makna dan tindak lanjut yang bertolak belakang. **Kondisi data kosong** berarti komunikasi ke backend berjalan normal (`200 OK`), hanya saja memang belum ada transaksi pesanan pada status tersebut—sehingga pengguna cukup diberi informasi bahwa daftar masih kosong atau diminta mengganti filter, bukan ditakut-takuti dengan ikon kerusakan sistem. Sebaliknya, **kondisi error** menandakan adanya kegagalan teknis yang menghalangi pengambilan data dari server, sehingga aplikasi wajib memberi tahu pengguna bahwa terjadi gangguan dan menyediakan tombol **"Coba Lagi"** untuk mengulang pemanggilan API.