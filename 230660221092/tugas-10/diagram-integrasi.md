# Diagram Integrasi Data dan Proses Bisnis — LabKit Mobile

```mermaid
sequenceDiagram
    actor Mahasiswa as Pengguna (Mahasiswa/Laboran)
    participant UI as HalamanIntegrasiPengajuan
    participant SVC as IntegrasiService
    participant API as REST API Simulasi

    Mahasiswa->>UI: Membuka halaman daftar pengajuan
    UI->>UI: Set _sedangMemuat = true (tampil loading)
    UI->>SVC: ambilDataPengajuanTerintegrasi()
    par Eksekusi Paralel Future.wait
        SVC->>API: GET /users
        SVC->>API: GET /comments
        SVC->>API: GET /posts
    end
    API-->>SVC: Response JSON (Status 200)
    SVC->>SVC: Parsing fromJson, join userId & alatId, terapkan aturan status
    SVC-->>UI: Kembalikan List<DataPengajuanRingkas>
    UI->>UI: Set _sedangMemuat = false & tampilkan ListView.builder