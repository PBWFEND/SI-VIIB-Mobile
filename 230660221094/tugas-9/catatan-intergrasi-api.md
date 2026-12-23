
# CATATAN INTEGRASI REST API SIPUSKAM

## 1. API yang Digunakan

Aplikasi SIPUSKAM menggunakan JSONPlaceholder sebagai layanan REST API simulasi untuk menguji proses pengambilan dan pengiriman data.

**Base URL:**

`https://jsonplaceholder.typicode.com`

## 2. Endpoint dan Metode HTTP

| No. | Endpoint | Metode | Fungsi |
|---|---|---|---|
| 1 | `/posts` | GET | Mengambil daftar data dari server. |
| 2 | `/posts` | POST | Mengirimkan data baru ke server. |

## 3. Implementasi HTTP GET

HTTP GET digunakan untuk mengambil daftar data dari endpoint `/posts`.

**URL:**

`https://jsonplaceholder.typicode.com/posts`

Respons dari server berupa kumpulan data JSON yang berisi atribut:
- `userId`: ID pengguna.
- `id`: ID data.
- `title`: Judul.
- `body`: Isi data.

Data JSON kemudian diubah menjadi objek `DataBuku` menggunakan metode `fromJson()`.

## 4. Implementasi HTTP POST

HTTP POST digunakan untuk mengirimkan data baru ke endpoint `/posts`.

**URL:**

`https://jsonplaceholder.typicode.com/posts`

Data yang dikirimkan menggunakan format JSON:

```json
{
  "title": "Belajar Flutter REST API",
  "body": "Kikania Zahra",
  "userId": 1
}
```

Aplikasi memeriksa status respons HTTP `201 Created` sebagai tanda bahwa permintaan berhasil diproses.

**Catatan:** JSONPlaceholder hanya memberikan respons simulasi. Data yang dikirimkan tidak disimpan secara permanen pada server.

## 5. Struktur Model Data

Model `DataBuku` digunakan untuk merepresentasikan data yang diterima maupun dikirim oleh aplikasi.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `id` | String | Identitas data. |
| `judul` | String | Judul buku atau data. |
| `penulis` | String | Informasi penulis atau pengguna. |
| `kategori` | String | Kategori data. |
| `status` | String | Status ketersediaan. |

Konversi data JSON ke objek dilakukan menggunakan `DataBuku.fromJson()`, sedangkan konversi objek ke JSON menggunakan `toJson()`.

## 6. Penanganan Error

Aplikasi menerapkan beberapa mekanisme penanganan kesalahan:

1. **TimeoutException:** Menangani permintaan yang membutuhkan waktu terlalu lama.
2. **FormatException:** Menangani respons server dengan format JSON yang tidak sesuai.
3. **ClientException:** Menangani masalah komunikasi dengan server.
4. **HTTP Status Code:** Memeriksa kode respons untuk mengetahui keberhasilan atau kegagalan permintaan.
5. **Loading State:** Menampilkan indikator ketika aplikasi sedang mengambil data.
6. **Retry:** Menyediakan tombol untuk mengulangi proses pengambilan data apabila terjadi kesalahan.

## 7. Kesimpulan

Integrasi REST API pada aplikasi SIPUSKAM berhasil diterapkan menggunakan metode HTTP GET dan POST. Aplikasi dapat mengambil data dari server, mengirimkan data, serta menampilkan kondisi loading, keberhasilan, dan kesalahan selama proses komunikasi berlangsung.