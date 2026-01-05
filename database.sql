-- Masukkan ini di phpMyAdmin tab SQL

CREATE TABLE kandidat (
    id INT PRIMARY KEY AUTO_INCREMENT,
    no_urut INT NOT NULL,
    nama VARCHAR(100) NOT NULL,
    visi TEXT,
    votes INT DEFAULT 0,
    color VARCHAR(50) DEFAULT 'bg-blue-500'
);

CREATE TABLE pemilih (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nama_pemilih VARCHAR(100) NOT NULL,
    alamat VARCHAR(100) NOT NULL,
    kepala_keluarga VARCHAR(100) NOT NULL,
    waktu_vote TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tambah tabel log aktivitas admin
CREATE TABLE IF NOT EXISTS admin_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    action TEXT NOT NULL,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Masukkan Data Kandidat Awal
INSERT INTO kandidat (no_urut, nama, visi, color) VALUES 
(1, 'Candidat 1', 'Menciptakan kerukunan antar warga melalui musyawarah.', 'bg-blue-500'),
(2, 'Candidat 2', 'Transparansi anggaran dan modernisasi forum.', 'bg-emerald-500'),
(3, 'Candidat 3', 'Keamanan lingkungan adalah prioritas utama.', 'bg-amber-500'),
(4, 'Candidat 4', 'Membangun pemuda forum yang aktif dan kreatif.', 'bg-purple-500');


ALTER TABLE kandidat ADD COLUMN foto VARCHAR(255) DEFAULT NULL;
