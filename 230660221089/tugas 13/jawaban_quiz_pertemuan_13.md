# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB
- **Project:** LabKit Mobile (Sistem Peminjaman Alat Laboratorium Komputer)

---

## Soal 1 — Test Case

**Komponen utama test case:**
1. **ID Test Case** (contoh: `TC-01`)
2. **Skenario** (apa yang diuji)
3. **Kondisi awal** (*precondition*, misalnya form kosong atau item tersedia)
4. **Langkah pengujian** (urutan aksi pengguna)
5. **Input** (data uji yang dimasukkan)
6. **Expected result** (hasil yang seharusnya terjadi sesuai kebutuhan)
7. **Actual result** (hasil nyata yang diamati saat pengujian dijalankan)
8. **Status** (Lulus / Gagal)

**Perbedaan expected result dan actual result:**
* **Expected result** ditulis **sebelum** pengujian dijalankan berdasarkan dokumen kebutuhan dan aturan bisnis.
* **Actual result** dicatat **setelah** skenario benar-benar dijalankan dan merupakan fakta perilaku aplikasi yang terlihat. Bug ditemukan ketika *actual result* tidak sesuai dengan *expected result*.

---

## Soal 2 — Jenis Testing

| Jenis Testing | Perbedaan & Fokus Utama |
|:---|:---|
| **Static analysis** | Memeriksa kode tanpa menjalankannya untuk menemukan error sintaks, tipe data, dan aturan *lint* (contoh: `flutter analyze`). |
| **Unit test** | Menguji satu fungsi, validator, atau class secara terisolasi tanpa antarmuka widget. |
| **Widget test** | Menguji komponen UI (widget) dan interaksi pengguna seperti mengetuk tombol atau mengisi form pada lingkungan uji tanpa perangkat fisik. |
| **Integration test** | Menguji alur lengkap aplikasi secara menyeluruh (end-to-end) pada target emulator atau perangkat nyata. |
| **Manual functional test** | Pengujian skenario langsung oleh manusia, terutama untuk fitur yang bergantung pada perangkat keras atau dialog *permission* OS (seperti kamera pada **LabKit Mobile**). |

---

## Soal 3 — Widget Test

Fungsi kelima perintah dasar dalam `flutter_test`:
1. **`pumpWidget()`** — Memasang (*mount*) widget akar ke dalam lingkungan pengujian agar dapat dirender dan diuji.
2. **`find`** — Mencari widget tertentu di dalam widget tree (misalnya berdasarkan teks dengan `find.text(...)`, tipe widget, atau `Key`).
3. **`tap()`** — Mensimulasikan aksi ketukan jari pengguna pada widget yang ditemukan (seperti menekan tombol **Validasi & Kirim**).
4. **`pump()`** — Memicu pembangunan ulang frame widget setelah ada perubahan state atau interaksi agar hasil perubahan dapat diperiksa.
5. **`expect()`** — Membandingkan hasil aktual di widget tree dengan *expected result* (misalnya `findsOneWidget`) untuk menentukan apakah test lulus atau gagal.

---

## Soal 4 — Debugging

Langkah debugging berbasis bukti ketika tombol simpan menghasilkan dua data saat ditekan dua kali:
1. **Reproduksi bug:** Isi form valid, tekan tombol simpan dua kali dengan cepat, lalu pastikan masalah selalu muncul.
2. **Catat input dan actual result:** Catat bahwa dua item identik masuk ke daftar padahal hanya satu pengajuan yang diinginkan.
3. **Baca pesan analyzer atau log:** Periksa apakah ada peringatan atau urutan eksekusi handler penyimpanan yang terpanggil dua kali.
4. **Telusuri method dan state terkait:** Periksa widget tombol (`onPressed`) dan fungsi `_simpan` / `_kirimPengajuan`—lihat apakah tombol tetap aktif selama proses asynchronous.
5. **Susun hipotesis penyebab:** Tombol tidak dinonaktifkan saat request masih berlangsung (*missing loading guard*).
6. **Perbaiki satu penyebab:** Tambahkan flag `_sedangMengirim` dan ubah tombol menjadi `onPressed: _sedangMengirim ? null : _kirimPengajuan`.
7. **Jalankan test ulang & catat regresi:** Ulangi skenario *double tap* dan pastikan hanya satu data yang tersimpan.

---

## Soal 5 — Regresi

**Mengapa test yang sudah lulus perlu dijalankan kembali?**
Karena perubahan kode saat memperbaiki satu bug dapat secara tidak sengaja merusak fitur lain yang sebelumnya sudah benar (**regresi**). Menjalankan kembali seluruh test memastikan perbaikan tersebut aman dan tidak menimbulkan masalah baru.

**Contoh pada form pengajuan LabKit Mobile:**
Saat kita memperbaiki *double submit* dengan menambahkan flag `_sedangMengirim` pada tombol kirim, kita tetap harus menjalankan kembali test **TC-02** (field wajib kosong), **TC-03** (format email salah), dan **TC-01** (form valid). Jika kita keliru mengunci tombol `_sedangMengirim = true` sebelum pengecekan `_formKey.currentState!.validate()`, maka saat input kosong tombol bisa macet permanen.

---

## Soal 6 — Integritas Testing

Menghapus *assertion* atau mengubah *expected result* agar test lulus merupakan praktik yang salah karena **menyembunyikan bug tanpa memperbaiki akar masalahnya**. Test seharusnya menjadi alat pengukur kebenaran terhadap kebutuhan pengguna. Jika *assertion* dilemahkan hanya untuk mendapatkan status "hijau", aplikasi tetap membawa cacat ke pengguna akhir dan pengujian kehilangan nilai kepercayaannya.