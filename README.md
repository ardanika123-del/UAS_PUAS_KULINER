# PUASKULINER - Aplikasi Demo Kuliner CI4

Aplikasi pencarian, peninjauan, dan reservasi kuliner premium berbasis **CodeIgniter 4 (MVC)**, **Bootstrap 5**, **MySQL**, **Leaflet JS**, **DataTables**, **Chart.js**, dan **SweetAlert2**. Dibuat khusus untuk memenuhi rubrik penilaian dengan target nilai **Grade A**.

---

## 🚀 Fitur Utama & Implementasi Rubrik

### 1. Sistem Autentikasi & Akun
*   **Registrasi & Login**: Dilengkapi enkripsi `password_hash()` default, input email, dan foto profil.
*   **Multi-Role**: Pemisahan hak akses antara **Admin** (Mengelola seluruh data) dan **User** (Memberikan ulasan, favorit, dan mengajukan reservasi).
*   **Profil Pengguna**: Manajemen profil mandiri (ganti foto profil & ubah password aman).

### 2. CRUD Lokasi Kuliner & Pemrosesan Gambar
*   **Service Layer Pattern**: Logika dipisahkan dari controller ke `LocationService` untuk performa bersih.
*   **Image Processing**: Auto-resize foto yang diunggah menggunakan `CodeIgniter\Images\Handlers\GDHandler` dan pembersihan otomatis berkas fisik dari folder `uploads/` saat update/delete.

### 3. Transaksi Reservasi Meja (Transaction Process)
*   **Reservasi Meja**: User dapat memesan meja secara real-time pada halaman detail tempat kuliner.
*   **Notifikasi Email**: Sistem memicu pengiriman email notifikasi otomatis secara asinkron pasca reservasi sukses (disimulasikan ke `writable/logs/email_simulations.log` pada lingkungan lokal).

### 4. RESTful API & Dokumentasi
*   **Resource Controller**: Endpoint RESTful lengkap pada `/api/products` (GET, POST, PUT, DELETE).
*   **API Security**: Dilindungi header otentikasi token `X-API-KEY`.
*   **Dokumentasi API**: Terintegrasi di `/api/docs` untuk memudahkan pengujian (disajikan secara profesional untuk developer).

### 5. Integrasi API Eksternal (TheMealDB)
*   **Consume API**: Fitur resep masakan di `/recipes` yang dikonsumsi langsung dari *TheMealDB API*.
*   **Kinerja Tinggi**: Caching file (durasi 1 jam) untuk meminimalkan beban jaringan.
*   **Ketahanan Sistem**: Timeout 5 detik, loading spinner interaktif, dan penanganan error/offline jika API mati.

### 6. Dashboard Admin & Chart.js
*   **Statistik Dinamis**: Menampilkan total kuliner, kategori, reservasi, dan pengguna aktif.
*   **Grafik Interaktif**: Visualisasi sebaran kuliner per kategori (Pie Chart) dan status reservasi (Bar Chart) menggunakan **Chart.js**.

### 7. Ekspor Laporan
*   **Excel (CSV)**: Ekspor seluruh transaksi reservasi ke file Excel instan dengan enkripsi UTF-8 BOM agar terbaca rapi oleh MS Excel.
*   **PDF/Print**: Ekspor laporan reservasi ke PDF melalui Browser Print CSS khusus yang menyembunyikan elemen navigasi/sidebar untuk cetak yang rapi.

### 8. Audit Trail (Log Aktivitas)
*   Merekam setiap tindakan sensitif (login, edit profil, reservasi, CRUD lokasi) ke tabel `activity_logs` lengkap dengan IP address dan User Agent.

### 9. UI/UX Modern & Dark Mode
*   **DataTables**: Terintegrasi di seluruh tabel admin untuk pencarian, sorting, dan pagination instan.
*   **SweetAlert2**: Digunakan untuk pop-up konfirmasi hapus data dan notifikasi sukses/gagal yang mewah.
*   **Dark Mode**: Fitur toggle mode gelap/terang asli Bootstrap 5.3 yang tersimpan di LocalStorage.

---

## 🛠️ Langkah Instalasi & Penggunaan

### 1. Kebutuhan Server
*   PHP >= 8.2 (aktifkan ekstensi `intl`, `mbstring`, `gd`, `mysqlnd`).
*   MySQL / MariaDB Server.
*   Apache Web Server (XAMPP).

### 2. Konfigurasi Awal
1.  Unduh/klon project ke direktori web server (e.g. `C:\xampp\htdocs\UTS_KULINER_FINAL`).
2.  Duplikat file `env` menjadi `.env` di direktori root.
3.  Sesuaikan pengaturan database pada `.env`:
    ```env
    database.default.hostname = localhost
    database.default.database = uts_kuliner
    database.default.username = root
    database.default.password =
    database.default.DBDriver = MySQLi
    ```

### 3. Migrasi dan Seeding Database
Jalankan perintah berikut di terminal/command prompt pada direktori root project:
```bash
# Jalankan migrasi tabel database
php spark migrate

# Masukkan data bawaan (Seeder)
php spark db:seed MainSeeder
```

### 4. Akun Pengguna Bawaan (Default Login)
Gunakan akun berikut untuk menguji fitur:

*   **Administrator**:
    *   Username: `admin`
    *   Password: `password`
    *   Role: Admin
*   **User Pengunjung**:
    *   Username: `user`
    *   Password: `password`
    *   Role: User

---

## 📂 Struktur Folder Penting
*   `app/Controllers/` : Pengontrol lalu lintas logika aplikasi.
*   `app/Services/` : Lapisan layanan (*Service Layer*) untuk CRUD utama, pengolahan file, dan reservasi.
*   `app/Models/` : Representasi data & skema tabel database.
*   `app/Views/` : Antarmuka visual (Bootstrap 5, Sidebar, Dark Mode).
*   `app/Libraries/` : Kelas pembantu (Logger Aktivitas & Simulasi Notifikasi Email).
*   `public/uploads/` : Folder penyimpanan berkas dinamis (foto lokasi, foto profil).
