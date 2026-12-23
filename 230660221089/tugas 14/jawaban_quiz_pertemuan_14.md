# Jawaban Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Project:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Soal 1 — Integrasi Fitur

**Mengapa integrasi fitur memerlukan satu model data yang dipakai bersama?**
Agar seluruh halaman (daftar, detail, form, dan filter) berbicara dengan **kontrak data, nama field, dan tipe data yang sama** (contoh: `DataPengajuan` dengan `id` unik dan `enum StatusPengajuan`). Hal ini memudahkan pemeliharaan kode serta memastikan perubahan data di satu halaman langsung dikenali oleh halaman lain.

**Risiko apabila setiap halaman memiliki model sendiri:**
* **Ketidakkonsistenan tipe data:** Misalnya halaman daftar memakai `String status`, sedangkan halaman detail memakai `int statusCode`.
* **Sulit dirawat & rawan bug:** Setiap kali ada penambahan field baru, developer harus memperbarui banyak kelas salinan dan rawan terlewat.
* **Data tidak sinkron:** Saat status berubah di halaman detail, halaman daftar gagal memetakan perubahan tersebut.

---

## Soal 2 — Sumber Data

**Apa yang dimaksud satu sumber data (*single source of truth*)?**
Satu sumber data berarti seluruh data utama aplikasi hanya diambil, disimpan, dan diubah melalui **satu service atau repository terpusat**, bukan dibaca dari sumber atau salinan list yang berbeda-beda di setiap halaman.

**Hubungan antara service, state halaman, dan widget:**
1. **Service / Repository:** Bertugas mengambil, menambah, dan memperbarui data dari API atau penyimpanan lokal.
2. **State halaman:** Menyimpan salinan hasil terbaru dari service untuk kebutuhan tampilan halaman saat ini (termasuk status *loading* dan *error*).
3. **Widget:** Hanya bertugas menampilkan data dari state dan meneruskan aksi pengguna kembali ke state/service (tidak mengakses API secara langsung).

---

## Soal 3 — Tata Letak Responsif

**Kapan `LayoutBuilder` lebih tepat digunakan daripada `MediaQuery.sizeOf`?**
`LayoutBuilder` lebih tepat digunakan ketika keputusan tata letak bergantung pada **ruang yang tersedia dari widget induknya (`constraints.maxWidth`)**, bukan ukuran seluruh jendela layar. `MediaQuery.sizeOf(context)` lebih cocok dipakai di luar `LayoutBuilder` untuk kebutuhan global seperti padding layar.

**Contoh kasus pada halaman daftar dan detail:**
Pada **LabKit Mobile**, jika lebar ruang yang tersedia `constraints.maxWidth >= 720` piksel (tablet atau jendela web lebar), `LayoutBuilder` menampilkan **dua kolom** (daftar pengajuan di sebelah kiri dan panel detail/filter di sebelah kanan). Jika lebarnya `< 720` piksel (ponsel atau jendela sempit 400 px), `LayoutBuilder` menyusunnya menjadi **satu kolom vertikal** yang bisa digulir agar tidak terjadi `RenderFlex overflowed`.

---

## Soal 4 — Keadaan Antarmuka

**Mengapa keadaan kosong, keadaan gagal, dan keadaan memuat perlu dibedakan?**
Karena ketiganya memiliki **penyebab teknis dan tindakan lanjutan yang berbeda** bagi pengguna:
* **Memuat (*loading*):** Data sedang diproses — pengguna cukup menunggu.
* **Kosong (*empty*):** Permintaan berhasil, tetapi memang belum ada data / filter tidak cocok — pengguna dapat menambah data baru atau mengubah filter.
* **Gagal (*error*):** Terjadi gangguan koneksi atau server — pengguna perlu diberi tombol **Coba Lagi**.

**Akibatnya jika ketiganya memakai pesan yang sama:**
Pengguna akan kebingungan—mengira aplikasi rusak padahal data memang masih kosong, atau sebaliknya terus menunggu pada layar kosong padahal koneksi internet terputus sehingga tidak tahu harus menekan **Coba Lagi**.

---

## Soal 5 — Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile beserta target praktis dan cara menerapkannya:

| Aspek | Target Praktis | Cara Menerapkan pada Flutter |
|:------|:---------------|:-----------------------------|
| **Target sentuh** | Minimal `48 x 48` piksel | Gunakan `minimumSize: const Size.fromHeight(48)` pada `FilledButton`/`OutlinedButton` dan ukuran standar `IconButton`. |
| **Kontras teks** | Minimal `4.5:1` untuk teks normal | Ambil pasangan warna teks dan latar dari `ColorScheme` (misalnya `primary` dengan `onPrimary`), hindari teks abu muda di atas putih. |
| **Label & makna warna** | Nama aksi terbaca pembaca layar; status tidak hanya warna | Beri `tooltip` pada setiap `IconButton` dan tampilkan teks status (`Menunggu`, `Disetujui`, `Ditolak`) di samping indikator warna. |

---

## Soal 6 — Candidate Release

**Komponen catatan rilis *candidate release*:**
1. Nomor versi (contoh: `1.0.0-rc.1`)
2. Tanggal build
3. Target platform (web / emulator Android)
4. Daftar fitur utama yang sudah terintegrasi
5. Perbaikan bug pada versi tersebut
6. Batasan pengujian yang diketahui apa adanya
7. Cara menjalankan aplikasi serta versi Flutter/Dart yang dipakai

**Mengapa versi bertanda `rc` perlu dicatat dan diuji oleh pihak lain sebelum final?**
Akhiran `rc` (*release candidate*) menandakan versi kandidat yang fitur utamanya sudah lengkap tetapi belum dijamin bebas masalah di semua lingkungan. Pencatatan versi memudahkan pelacakan bila ada perbaikan lanjutan (`rc.2`), sedangkan pengujian oleh pihak lain (pengguna/teman sejawat) membantu menemukan bug alur, kebingungan UI, atau masalah tata letak yang tidak disadari oleh pengembangnya sendiri.