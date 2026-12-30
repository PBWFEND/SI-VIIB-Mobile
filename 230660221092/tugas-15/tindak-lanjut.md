# Daftar Tindak Lanjut Perbaikan — LabKit Mobile

- **Nama**: Cecilia Erisca
- **NIM**: 230660221092
- **Kelas**: SI-VIIB

---

| No. | Temuan dan bukti | Prioritas | Tindakan perbaikan | Status |
|:---:|:-----------------|:---------|:------------------|:------:|
| **1** | Integrasi penyimpanan data masih menggunakan `PengajuanRepository` lokal in-memory (`pemetaan-kebutuhan.md`). | **Tinggi** | Menghubungkan repository ke backend REST API kampus HTTPS (atau penyimpanan lokal persisten) sebelum pengumpulan UAS agar data tidak hilang saat aplikasi dimuat ulang. | Belum |
| **2** | Pengujian `TC-07` pada emulator/perangkat Android fisik dan build APK release belum selesai (`catatan-pengujian.md`). | **Tinggi** | Memastikan Android SDK & emulator siap melalui `flutter doctor`, menjalankan `flutter build apk --release`, dan menguji pemasangan APK. | Belum |
| **3** | Penyimpanan token sesi masih menggunakan `SimulasiSecureTokenStorage` di memori (`tugas-12/lib/services/keamanan_service.dart`). | **Sedang** | Mengganti implementasi dengan package `flutter_secure_storage` saat aplikasi terhubung ke endpoint autentikasi production. | Belum |
| **4** | Validasi silang oleh satu pengguna lain menggunakan `dokumentasi-penggunaan.md` belum dilakukan (poin 10 daftar periksa). | **Rendah** | Meminta satu rekan sekelas mencoba mengikuti langkah instalasi di `dokumentasi-penggunaan.md` untuk memastikan tidak ada langkah yang terlewat. | Belum |