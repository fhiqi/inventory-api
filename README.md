# Inventory API

REST API untuk mencatat stok barang beserta transaksi barang masuk dan keluar.
Dibuat sebagai proyek portofolio back-end.

## Fitur (rencana)
- [ ] CRUD data barang
- [ ] Pencatatan transaksi barang masuk dan keluar (stok ter-update otomatis)
- [ ] Autentikasi pengguna dengan JWT (admin dan staf)
- [ ] Laporan: stok akhir, riwayat transaksi, peringatan stok menipis
- [ ] Dokumentasi API

## Teknologi
- Node.js dan Express
- PostgreSQL
- Git dan GitHub

## Struktur database
![ERD](docs/erd.png)

- `barang`: data master barang dan stok saat ini
- `transaksi`: riwayat barang masuk dan keluar (satu barang memiliki banyak transaksi)

## Cara menjalankan
Bagian ini akan dilengkapi seiring perkembangan proyek.

## Status
Dalam pengembangan. Progres dicatat lewat riwayat commit.