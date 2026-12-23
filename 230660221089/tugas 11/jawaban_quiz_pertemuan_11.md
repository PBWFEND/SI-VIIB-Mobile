# Jawaban Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Project:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Soal 1 — Pemilihan Fitur

**Pertanyaan:** Bagaimana Anda memilih fitur perangkat berdasarkan tujuan pengguna dan proses bisnis? Berikan satu contoh fitur beserta alasan pemilihannya.

**Jawaban:**
Pemilihan fitur perangkat dilakukan dengan memetakan **aktor**, **tujuan pengguna**, **masalah pada proses bisnis**, **data keluaran yang dibutuhkan**, serta **konsekuensi permission dan platform target**. Fitur tidak boleh ditambahkan hanya sebagai hiasan teknis, melainkan harus benar-benar menyelesaikan hambatan nyata pada alur aplikasi.

**Contoh pada LabKit Mobile:**
Saya memilih fitur **Kamera & Galeri (`image_picker`)** untuk **lampiran foto bukti kondisi alat laboratorium** saat mahasiswa (Raka) mengajukan peminjaman atau serah-terima alat.
* **Tujuan pengguna:** Mahasiswa dapat mendokumentasikan kondisi fisik alat (misalnya *Laptop Dell XPS 13* atau *Proyektor Epson EB-X400*) sebelum digunakan, dan laboran (Bu Sari) dapat memverifikasi bukti visual tersebut saat menyetujui pengajuan.
* **Data keluaran:** Objek `XFile` (berisi `path`, `name`, dan `readAsBytes()` untuk preview lintas platform termasuk web).
* **Alasan pemilihan:** Mengurangi sengketa kerusakan alat dan mempercepat verifikasi dibanding pencatatan manual di buku log. Fitur ini juga selaras dengan rencana kebutuhan sejak Tugas 1 yang menyebutkan peran kamera dalam proses peminjaman alat laboratorium.

---

## Soal 2 — Permission

**Pertanyaan:** Mengapa fitur perangkat memerlukan permission? Sebutkan kondisi yang harus ditangani aplikasi ketika permission diminta, ditolak, atau tidak tersedia.

**Jawaban:**
Fitur perangkat seperti kamera, galeri, lokasi, dan mikrofon mengakses **sumber daya privat dan perangkat keras sensitif** milik pengguna. Sistem operasi (Android/iOS) menerapkan model *permission* untuk melindungi privasi dan keamanan pengguna sehingga aplikasi tidak dapat mengambil foto atau data tanpa persetujuan eksplisit.

Kondisi yang harus ditangani aplikasi:
1. **Permission belum diminta / sedang diminta:** Tampilkan penjelasan singkat atau alur yang jelas saat dialog izin sistem operasi muncul, jangan langsung menampilkan pesan gagal.
2. **Permission ditolak (*denied* / *permanently denied*):** Tampilkan pesan yang ramah dan menjelaskan alasan mengapa izin kamera/galeri diperlukan untuk melampirkan bukti kondisi alat, serta sediakan tombol alternatif (misalnya pilih dari galeri, coba lagi, atau instruksi mengaktifkan izin di Pengaturan perangkat).
3. **Permission atau perangkat tidak tersedia:** Tangani kondisi ketika perangkat tidak memiliki kamera (misalnya emulator tanpa kamera atau keterbatasan browser tertentu) dengan menangkap exception (`PlatformException`) dan menampilkan pesan informatif agar aplikasi tidak *crash*.

---

## Soal 3 — Pembatalan Pemilihan

**Pertanyaan:** Apa arti nilai `XFile?` yang bernilai `null` ketika pengguna memilih gambar? Jelaskan bagaimana aplikasi harus merespons kondisi tersebut.

**Jawaban:**
Nilai `XFile?` yang bernilai `null` berarti **pengguna membatalkan proses pengambilan foto atau pemilihan gambar dari galeri** (misalnya menekan tombol *Back* atau *Cancel* sebelum memilih foto). Nilai `null` **bukanlah error sistem atau kegagalan package**.

**Cara aplikasi merespons pada LabKit Mobile:**
* Aplikasi **tidak boleh** menampilkan pesan error merah atau dialog kegagalan.
* Aplikasi harus **mempertahankan state sebelumnya** (jika sebelumnya sudah ada foto bukti yang dipilih, foto tersebut tetap tampil; jika belum ada, tetap tampilkan area kosong).
* Tampilkan umpan balik ringan yang netral (misalnya `SnackBar` bertuliskan *"Pemilihan foto dibatalkan."* atau status informasi halus) agar pengguna tahu aksi pembatalan diproses dengan benar.

---

## Soal 4 — Service Layer

**Pertanyaan:** Jelaskan tanggung jawab service layer pada penggunaan fitur perangkat. Mengapa pemanggilan package dan pengelolaan permission sebaiknya tidak ditulis langsung di widget?

**Jawaban:**
**Tanggung jawab service layer (`FotoService`)** pada penggunaan fitur perangkat meliputi:
1. Mengisolasi seluruh pemanggilan package eksternal (seperti `ImagePicker`).
2. Menangani konfigurasi parameter teknis (sumber kamera/galeri, batas resolusi `maxWidth`, kualitas kompresi `imageQuality`).
3. Menangkap dan menerjemahkan error platform (`PlatformException`, seperti izin kamera ditolak atau kamera tidak tersedia) menjadi hasil/tipe error yang mudah dipahami oleh antarmuka.
4. Mengembalikan data yang bersih (`XFile?` atau `Uint8List` untuk preview) tanpa menampilkan widget UI secara langsung.

**Alasan tidak ditulis langsung di widget:**
* **Pemisahan tanggung jawab (*Separation of Concerns*):** Widget fokus pada tata letak UI dan pengelolaan state tampilan, sedangkan logika perangkat keras berada di service.
* **Kemudahan pengujian & pemeliharaan:** Jika di masa depan package `image_picker` diganti atau ditambah validasi ukuran file, perubahan cukup dilakukan di satu file service tanpa membongkar banyak file widget.
* **Keterbacaan kode:** Kode widget tetap ringkas dan tidak tercampur dengan detail exception platform.

---

## Soal 5 — State Fitur Perangkat

**Pertanyaan:** Sebutkan state minimal yang perlu ditangani saat menggunakan fitur perangkat. Jelaskan perbedaan perlakuan untuk kondisi berhasil, dibatalkan, dan permission ditolak.

**Jawaban:**
State minimal yang perlu ditangani pada **LabKit Mobile** adalah:
1. **Idle / Kosong** (belum ada foto bukti yang dipilih)
2. **Loading** (kamera/galeri sedang dibuka atau foto sedang diproses)
3. **Berhasil** (foto `XFile` berhasil diperoleh dan divalidasi)
4. **Dibatalkan** (pengguna menutup kamera/galeri tanpa memilih foto)
5. **Permission ditolak** (pengguna menolak izin akses kamera/galeri)
6. **Error** (terjadi kegagalan perangkat, format tidak valid, atau error package)

**Perbedaan perlakuan:**

| Kondisi | Perlakuan Antarmuka & State |
|:---|:---|
| **Berhasil** | Simpan `XFile` dan bytes preview ke state, tampilkan pratinjau gambar beserta nama file/ukuran, serta aktifkan tombol lanjut/kirim pengajuan. |
| **Dibatalkan** | Pertahankan foto/state sebelumnya tanpa menghapus data lama, matikan loading, dan tampilkan informasi netral (*bukan* pesan error). |
| **Permission ditolak** | Tampilkan banner/pesan berwarna peringatan yang menjelaskan alasan izin dibutuhkan serta tombol **Coba Lagi** atau petunjuk membuka pengaturan aplikasi di perangkat. |