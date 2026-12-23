# Daftar Tindak Lanjut — LabKit Mobile (Menuju UAS / Pertemuan 16)

- **Nama:** Intan Nurdewi Sekarnasih
- **NIM:** 230660221089
- **Kelas:** SI-VIIB

---

| No. | Temuan dan Bukti | Prioritas | Tindakan Perbaikan | Status |
|:---:|:-----------------|:---------:|:-------------------|:------:|
| 1 | Berkas bukti pengujian di `bukti-pengujian/` dan kolom **Hasil Aktual** pada `catatan-pengujian.md` perlu diisi dengan hasil eksekusi nyata. | **Tinggi** | Jalankan `flutter analyze`, `flutter test`, dan skenario `TC-01`–`TC-08`, simpan tangkapan layar, lalu perbarui status test case sebelum UAS. | Belum |
| 2 | Pengujian kamera langsung dan dialog *permission* (`TC-06`) belum dapat diuji penuh pada target web Chrome. | **Sedang** | Uji fitur kamera dan penolakan izin pada emulator atau perangkat fisik Android, lalu catat hasilnya. | Belum |
| 3 | Endpoint API masih menggunakan simulasi publik (`jsonplaceholder.typicode.com`) sehingga data POST tidak tersimpan permanen. | **Sedang** | Dokumentasikan batasan ini secara jelas di laporan UAS dan siapkan struktur service agar mudah dialihkan ke backend SI resmi. | Proses |
| 4 | Penyimpanan token autentikasi aman (`flutter_secure_storage`) belum terintegrasi karena belum ada endpoint login. | **Rendah** | Pertahankan kontrak `TokenStorage` dan jadikan rekomendasi pengembangan lanjutan pada laporan UAS. | Belum |