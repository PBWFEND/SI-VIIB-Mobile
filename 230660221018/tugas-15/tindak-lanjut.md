# Tindak Lanjut Pengembangan SIPORA

## 1. Tujuan

Dokumen ini berisi catatan mengenai bagian aplikasi SIPORA yang masih dapat ditingkatkan setelah proses implementasi dan pengujian. Catatan ini digunakan sebagai bahan evaluasi untuk pengembangan selanjutnya.

## 2. Daftar Tindak Lanjut

| No. | Temuan atau Keterbatasan | Prioritas | Rencana Tindakan | Status |
|---|---|---|---|---|
| 1 | Data statistik Beranda masih menggunakan data lokal/contoh | Sedang | Mengintegrasikan data statistik dengan REST API | Belum dilakukan |
| 2 | Pemilihan dokumen hanya menyimpan nama file | Sedang | Mengembangkan fitur unggah berkas secara aktual | Belum dilakukan |
| 3 | Backend masih menggunakan RESTful API Dev | Sedang | Mengevaluasi penggunaan backend yang sesuai untuk penerapan aplikasi | Perlu evaluasi |
| 4 | Pengelolaan API key perlu diperhatikan untuk keamanan | Tinggi | Menyiapkan mekanisme pengelolaan secret yang lebih aman sebelum deployment | Perlu evaluasi |
| 5 | Pengujian pada berbagai ukuran layar dan perangkat masih dapat diperluas | Rendah | Melakukan pengujian tambahan pada beberapa ukuran layar dan perangkat | Perlu pengujian lanjutan |

## 3. Penjelasan Tindak Lanjut

### A. Integrasi Data Beranda

Data statistik pada halaman Beranda masih menggunakan data lokal atau contoh. Pengembangan selanjutnya dapat dilakukan dengan menghubungkan data tersebut ke REST API agar informasi yang ditampilkan lebih sesuai dengan data pengajuan sebenarnya.

### B. Implementasi Unggah Dokumen

Fitur pemilihan dokumen saat ini belum melakukan pengiriman file ke server. Oleh karena itu, diperlukan pengembangan mekanisme unggah berkas agar dokumen pendukung dapat disimpan dan diakses melalui sistem.

### C. Evaluasi Backend

Penggunaan RESTful API Dev membantu proses pengujian fitur CRUD. Namun, untuk penggunaan jangka panjang, diperlukan evaluasi terhadap backend yang dapat mendukung pengelolaan data secara lebih terstruktur.

### D. Keamanan API Key

API key merupakan bagian dari konfigurasi akses layanan API. Sebelum aplikasi diterapkan pada lingkungan produksi, mekanisme penyimpanan dan pengelolaan secret perlu diperhatikan agar informasi sensitif tidak terekspos.

### E. Pengujian Lanjutan

Pengujian tambahan dapat dilakukan pada berbagai ukuran layar dan perangkat untuk memastikan tampilan serta interaksi aplikasi tetap berjalan dengan baik.

## 4. Kesimpulan

Secara umum, fitur utama SIPORA telah berhasil diuji. Meskipun demikian, beberapa bagian masih dapat dikembangkan untuk meningkatkan kelengkapan fungsi, keamanan, dan kesiapan aplikasi apabila akan diterapkan pada penggunaan yang lebih luas.