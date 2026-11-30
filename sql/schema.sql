-- Skema database Inventory API
-- Menghapus tabel lama (urutan: tabel yang bergantung dulu), lalu membuat ulang.

DROP TABLE IF EXISTS transaksi;
DROP TABLE IF EXISTS barang;

CREATE TABLE barang (
  id SERIAL PRIMARY KEY,
  kode VARCHAR(20) UNIQUE NOT NULL,
  nama VARCHAR(100) NOT NULL,
  kategori VARCHAR(50),
  stok INT NOT NULL DEFAULT 0 CHECK (stok >= 0),
  stok_minimum INT NOT NULL DEFAULT 0 CHECK (stok_minimum >= 0),
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE transaksi (
  id SERIAL PRIMARY KEY,
  barang_id INT NOT NULL REFERENCES barang(id),
  jenis VARCHAR(10) NOT NULL CHECK (jenis IN ('MASUK', 'KELUAR')),
  jumlah INT NOT NULL CHECK (jumlah > 0),
  catatan TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Indeks untuk mempercepat pencarian transaksi per barang
CREATE INDEX idx_transaksi_barang_id ON transaksi(barang_id);