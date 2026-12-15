# Refleksi Tugas 12

1. Risiko keamanan paling penting pada project adalah input yang tidak valid atau file lampiran yang tidak sesuai karena dapat menghasilkan data tidak konsisten dan berisiko jika kelak diteruskan ke backend.
2. Mitigasi yang dipilih adalah memvalidasi field wajib, panjang teks, format email, kategori yang diizinkan, serta format dan ukuran lampiran pada sisi client, lalu menerapkan validasi ulang pada server.
3. Hal yang masih perlu diperbaiki adalah menambahkan validasi server, autentikasi dan pengelolaan token yang aman jika dibutuhkan, serta menguji permission dan keamanan pada perangkat target.
