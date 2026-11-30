-- 1. Jumlah barang per kategori
SELECT kategori, COUNT(*) AS jumlah_barang FROM barang GROUP BY kategori;

-- 2. Total stok per kategori dengan stok di atas 50
SELECT kategori, SUM(stok) AS total_stok FROM barang WHERE stok > 50 GROUP BY kategori;
SELECT kategori, SUM(stok) AS total_stok FROM barang GROUP BY kategori HAVING SUM(stok) > 50;

-- 3. Riwayat transaksi beserta nama barang pakai join
SELECT t.id, b.nama,t.jenis, t.jumlah, t.catatan
FROM transaksi t
JOIN barang b ON b.id = t.barang_id;

-- 4. Total barang masuk dan keluar per barang (tampilkan nama barang)
SELECT b.nama, 
       SUM(CASE WHEN t.jenis = 'MASUK' THEN t.jumlah ELSE 0 END) AS total_masuk,
       SUM(CASE WHEN t.jenis = 'KELUAR' THEN t.jumlah ELSE 0 END) AS total_keluar
FROM barang b
JOIN transaksi t ON b.id = t.barang_id
GROUP BY b.id, b.nama;

-- 5. Barang yang belum pernah ada transaksinya
SELECT b.nama
FROM barang b
LEFT JOIN transaksi t ON b.id = t.barang_id
WHERE t.barang_id IS NULL;

-- 6. Riwayat transaksi, yang terbaru di atas
SELECT t.id, b.nama, t.jenis, t.jumlah, t.catatan
FROM transaksi t
JOIN barang b ON b.id = t.barang_id
ORDER BY t.created_at DESC, t.id DESC;

-- 7. Stok bersih per barang (total masuk dikurangi total keluar) dengan nama barang
SELECT b.nama, 
       SUM(CASE WHEN t.jenis = 'MASUK' THEN t.jumlah ELSE 0 END) - 
       SUM(CASE WHEN t.jenis = 'KELUAR' THEN t.jumlah ELSE 0 END) AS stok_bersih
FROM barang b
JOIN transaksi t ON b.id = t.barang_id
GROUP BY b.id, b.nama;

-- 8. Nama barang dengan jumlah transaksinya
SELECT b.nama, COUNT(t.id) AS jumlah_transaksi
FROM barang b
LEFT JOIN transaksi t ON b.id = t.barang_id
GROUP BY b.id, b.nama;

-- 9. Barang dengan total keluar lebih dari 10
SELECT b.nama, 
       SUM(CASE WHEN t.jenis = 'KELUAR' THEN t.jumlah ELSE 0 END) AS total_keluar
FROM barang b
JOIN transaksi t ON b.id = t.barang_id
GROUP BY b.id, b.nama
HAVING SUM(CASE WHEN t.jenis = 'KELUAR' THEN t.jumlah ELSE 0 END) > 10;