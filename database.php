<?php
class Database {
    // Atur konfigurasi database Anda di sini
    private $host     = "localhost";
    private $username = "root";
    private $password = ""; // Kosongkan jika menggunakan XAMPP bawaan
    private $database = "db_rumahsakit";
    public $conn;

    // Constructor: otomatis berjalan saat objek class Database dibuat
    public function __construct() {
        // Membuat koneksi ke MySQL menggunakan fungsi OOP mysqli
        $this->conn = new mysqli($this->host, $this->username, $this->password, $this->database);

        // Memeriksa apakah koneksi berhasil atau gagal
        if ($this->conn->connect_error) {
            // Jika gagal, hentikan program dan tampilkan pesan error
            die("Koneksi ke database gagal: " . $this->conn->connect_error);
        } else {
            // Jika berhasil, tampilkan pesan sukses
            echo "Sukses! Berhasil terhubung ke database<br>";
        }
    }
}

// Tambahkan kode di bawah ini untuk mengetes apakah file ini berhasil terhubung
$db = new Database();
?>