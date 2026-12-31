# 0012. Sesi generik dan bukti AC-11

[Spesifikasi](index.md)

## Context

ID terdaftar belum tentu punya sesi. Pergantian fokus dapat menyembunyikan sesi yang masih berisi nilai.

Kebocoran paling mudah luput ketika sesi yang dihapus segera digantikan sesi baru dengan AppId sama.

## Options considered

### Option 1: Satu penyedia generik dan referensi sesi buram

U membuka secara sinkron dan mempertahankan state per SessionId. Hanya tampilan aktif dipasang. (basis: PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 9.2 dan Identitas sesi unik dan pelepasan deterministik)

**Pros**

- Nilai bertahan tanpa aktivitas visual tersembunyi.

**Cons**

- Penyedia harus bisa memasang kembali kontrol dengan fokus logis.

### Option 2: Pohon tampilan terpisah yang disimpan per sesi

Simpan setiap pohon di luar host aktif, pasang ulang sesuai tujuan. (basis: alternatif desain untuk PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 9.2)

**Pros**

- Identitas kontrol lebih mudah dipertahankan.

**Cons**

- Retensi memori dan risiko callback usang lebih tinggi.

## Rationale

AC-11 mengukur perilaku satu ID baru dalam proses yang sama. Memisahkan nilai sesi dari pohon visual memungkinkan pengujian AC-19 dan AC-24 tanpa aturan per ID.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 9.2 dan §9.

**Practices & standards**

- Identitas sesi unik dan pelepasan deterministik.

**Links**

Tidak ada tautan eksternal khusus keputusan ini. Acuan perilaku berasal dari PRD.
