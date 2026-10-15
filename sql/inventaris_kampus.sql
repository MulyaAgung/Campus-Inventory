CREATE DATABASE IF NOT EXISTS inventaris_kampus CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE inventaris_kampus;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS peminjaman;
DROP TABLE IF EXISTS barang;
DROP TABLE IF EXISTS kategori;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE users (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nama VARCHAR(120) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 role ENUM('admin','petugas') NOT NULL DEFAULT 'petugas',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE kategori (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nama VARCHAR(100) NOT NULL UNIQUE,
 deskripsi TEXT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE barang (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 kode VARCHAR(40) NOT NULL UNIQUE,
 nama VARCHAR(160) NOT NULL,
 kategori_id INT UNSIGNED NOT NULL,
 lokasi VARCHAR(160) NULL,
 stok_total INT UNSIGNED NOT NULL DEFAULT 0,
 stok_tersedia INT UNSIGNED NOT NULL DEFAULT 0,
 kondisi ENUM('baik','perlu_perbaikan','rusak') NOT NULL DEFAULT 'baik',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_barang_kategori FOREIGN KEY(kategori_id) REFERENCES kategori(id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE peminjaman (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id INT UNSIGNED NOT NULL,
 barang_id INT UNSIGNED NOT NULL,
 jumlah INT UNSIGNED NOT NULL DEFAULT 1,
 tanggal_pinjam DATE NOT NULL,
 tanggal_kembali DATE NOT NULL,
 status ENUM('menunggu','dipinjam','dikembalikan','dibatalkan') NOT NULL DEFAULT 'menunggu',
 catatan TEXT NULL,
 dibuat_oleh INT UNSIGNED NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 CONSTRAINT fk_peminjaman_user FOREIGN KEY(user_id) REFERENCES users(id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_peminjaman_barang FOREIGN KEY(barang_id) REFERENCES barang(id) ON UPDATE CASCADE ON DELETE RESTRICT,
 CONSTRAINT fk_peminjaman_admin FOREIGN KEY(dibuat_oleh) REFERENCES users(id) ON UPDATE CASCADE ON DELETE SET NULL,
 INDEX idx_peminjaman_status(status), INDEX idx_peminjaman_tanggal(tanggal_pinjam,tanggal_kembali)
) ENGINE=InnoDB;
-- Password awal admin: Admin123! (gunakan password_hash di PHP, bukan menyimpan plaintext)
INSERT INTO users(nama,email,password,role) VALUES ('Administrator','admin@inventaris.local','$2y$10$D0a4QH7rG3o9wXl6Fj6z5e2vJq7Q4mYx0t0t0t0t0t0t0t0t0t0t0','admin');
-- Akun demo menggunakan hash valid dibuat oleh setup_admin.php di folder utama.
INSERT INTO kategori(nama,deskripsi) VALUES ('Elektronik','Perangkat elektronik dan presentasi'),('Peralatan Laboratorium','Alat praktikum dan penelitian'),('Perlengkapan Umum','Peralatan penunjang kegiatan kampus');
INSERT INTO barang(kode,nama,kategori_id,lokasi,stok_total,stok_tersedia,kondisi) VALUES ('INV-001','Proyektor Epson',1,'Ruang Sarpras',5,5,'baik'),('INV-002','Laptop Lenovo',1,'Lab Komputer',8,8,'baik'),('INV-003','Kamera DSLR',1,'Ruang Multimedia',3,3,'baik'),('INV-004','Mikroskop Digital',2,'Laboratorium IPA',4,4,'baik'),('INV-005','Tripod Kamera',3,'Ruang Multimedia',6,6,'baik');
