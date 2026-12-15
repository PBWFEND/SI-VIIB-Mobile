
# Navigation Flow – APK Catatan

## 1. Daftar Route

| Nama Route | Layar | Kebutuhan yang Dipenuhi | Initial Route |
|---|---|---|---|
| `/` | Beranda / Daftar Catatan | F-02, F-05, F-06, F-07 | Ya |
| `/detail` | Detail Catatan | F-03, F-05, F-08 | Tidak |
| `/form` | Form Tambah / Edit Catatan | F-01, F-04, F-07 | Tidak |

## 2. Diagram Navigation Flow

```mermaid
flowchart TD
    A["Beranda / Daftar Catatan<br/>Route: /"] -->|"Pilih catatan<br/>arguments: objek Catatan"| B["Detail Catatan<br/>Route: /detail"]

    A -->|"Tambah catatan"| C["Form Tambah Catatan<br/>Route: /form"]

    B -->|"Edit catatan<br/>arguments: objek Catatan"| D["Form Edit Catatan<br/>Route: /form"]

    C -->|"Simpan catatan<br/>Navigator.pop dengan hasil Catatan"| A

    D -->|"Simpan perubahan<br/>Navigator.pop dengan hasil Catatan"| B

    B -->|"Kembali"| A
    C -->|"Batal / Kembali"| A
    D -->|"Batal / Kembali"| B
```

## 3. Pengiriman Data Antarlayar

Data catatan dikirim dari layar Beranda menuju layar Detail menggunakan `arguments` pada `Navigator.pushNamed`. Data yang dikirim berupa objek `Catatan` yang berisi judul, isi, kategori, dan status.

Pada proses tambah atau edit, layar Form mengembalikan objek `Catatan` menggunakan `Navigator.pop(context, hasil)`. Layar sebelumnya menerima hasil tersebut dan memperbarui daftar catatan.

## 4. Alasan Pemilihan Initial Route

Route `/` dipilih sebagai initial route karena Beranda merupakan layar utama yang menampilkan seluruh catatan pengguna. Layar ini memenuhi kebutuhan Must-have F-02, yaitu melihat daftar catatan, serta menjadi titik awal untuk melakukan penambahan, pembacaan detail, pengubahan, dan penghapusan catatan.
```
