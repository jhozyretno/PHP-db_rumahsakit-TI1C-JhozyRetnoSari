<?php
// Menyisipkan file database.php agar kelas Database bisa digunakan
require_once 'database.php';

// Kelas Dokter mewarisi seluruh properti dan fungsi dari kelas Database
class Dokter extends Database {
    
    // Fungsi untuk mengambil seluruh data dari tabel dokter
    public function tampilkanSemua() {
        $sql = "SELECT * FROM dokter";
        $result = $this->conn->query($sql);
        
        $data = [];
        if ($result && $result->num_rows > 0) {
            while ($row = $result->fetch_assoc()) {
                $data[] = $row;
            }
        }
        return $data;
    }
}

// Membuat objek dari kelas Dokter
$dokterModel = new Dokter();
$listDokter = $dokterModel->tampilkanSemua();
?>

<h2>Daftar Data Dokter</h2>

<table border="1" cellpadding="8" cellspacing="0">
    <thead>
        <tr>
            <th>ID Dokter</th>
            <th>Nama Dokter</th>
            <th>Spesialisasi</th>
        </tr>
    </thead>
    <tbody>
        <?php if (!empty($listDokter)): ?>
            <?php foreach ($listDokter as $dokter): ?>
                <tr>
                    <td><?= htmlspecialchars($dokter['id_dokter']); ?></td>
                    <td><?= htmlspecialchars($dokter['nama']); ?></td>
                    <td><?= htmlspecialchars($dokter['spesialisasi']); ?></td>
                </tr>
            <?php endforeach; ?>
        <?php else: ?>
            <tr>
                <td colspan="3" align="center">Tidak ada data dokter ditemukan.</td>
            </tr>
        <?php endif; ?>
    </tbody>
</table>