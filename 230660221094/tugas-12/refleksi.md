# Refleksi Pertemuan 12 — Validasi dan Keamanan Praktis

Risiko utama pada aplikasi SIPUSKAM adalah kemungkinan pengguna memasukkan data buku yang kosong atau tidak sesuai ketentuan serta belum adanya autentikasi dan validasi pada sisi server.  
Mitigasi yang telah dilakukan adalah menerapkan validasi input pada formulir, menggunakan HTTPS untuk komunikasi API, memeriksa respons server, serta menangani kesalahan dan timeout pada proses komunikasi.  
Perbaikan selanjutnya adalah mengembangkan backend sendiri dengan autentikasi pengguna, validasi server-side, dan penyimpanan data permanen agar keamanan serta keandalan aplikasi semakin meningkat.