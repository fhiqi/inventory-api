-- Data contoh untuk pengembangan
TRUNCATE transaksi, barang RESTART IDENTITY;

INSERT INTO barang (kode, nama, kategori, stok, stok_minimum) VALUES
('BRG-001', 'Kardus Besar', 'Kemasan', 120, 50),
('BRG-002', 'Lakban Bening', 'Kemasan', 30, 40),
('BRG-003', 'Pallet Plastik', 'Peralatan', 15, 10),
('BRG-004', 'Label Barcode', 'Alat Tulis', 500, 100),
('BRG-005', 'Sarung Tangan', 'APD', 8, 20),
('BRG-006', 'Helm Safety', 'APD', 25, 10);