<?php
// Menyisipkan file database.php agar kelas Database bisa digunakan
require_once 'database.php';

// Kelas Pasien mewarisi seluruh properti dan fungsi dari kelas Database
class Pasien extends Database {
    
    // Fungsi untuk mengambil seluruh data dari tabel pasien
    public function tampilkanSemua() {
        $sql = "SELECT * FROM pasien";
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

// Membuat objek dari kelas Pasien
$pasienModel = new Pasien();
$listPasien = $pasienModel->tampilkanSemua();
?>

<h2>Daftar Data Pasien</h2>

<table border="1" cellpadding="8" cellspacing="0">
    <thead>
        <tr>
            <th>No. RM</th>
            <th>Nama Pasien</th>
            <th>Alamat</th>
            <th>No. HP</th>
            <th>Jenis Kelamin</th>
            <th>Jenis Layanan</th>
            <th>Tanggal Lahir</th>
        </tr>
    </thead>
    <tbody>
        <?php if (!empty($listPasien)): ?>
            <?php foreach ($listPasien as $pasien): ?>
                <tr>
                    <td><?= htmlspecialchars($pasien['no_rm']); ?></td>
                    <td><?= htmlspecialchars($pasien['nama']); ?></td>
                    <td><?= htmlspecialchars($pasien['alamat']); ?></td>
                    <td><?= htmlspecialchars($pasien['no_hp']); ?></td>
                    <td><?= htmlspecialchars($pasien['jenis_kelamin'] == 'L' ? 'Laki-laki' : 'Perempuan'); ?></td>
                    <td><?= htmlspecialchars($pasien['jenis_layanan']); ?></td>
                    <td><?= htmlspecialchars($pasien['tgl_lahir']); ?></td>
                </tr>
            <?php endforeach; ?>
        <?php else: ?>
            <tr>
                <td colspan="7" align="center">Tidak ada data pasien ditemukan.</td>
            </tr>
        <?php endif; ?>
    </tbody>
</table>