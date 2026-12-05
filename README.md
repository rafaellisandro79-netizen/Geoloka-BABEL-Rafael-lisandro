# GeoLaka Babel — Pemetaan Geospasial Kecelakaan Lalu Lintas Bangka Belitung

Aplikasi web pemetaan digital dan basis data geospasial lokasi kecelakaan lalu lintas di Provinsi Kepulauan Bangka Belitung.

- **Penyusun:** Rafael Lisandro (`rafaellisandro79@gmail.com`)
- **Teknologi:** React, TypeScript, Tailwind CSS, Leaflet (OpenStreetMap), Express.js, MySQL 8.4.3

## Fitur Utama
1. **Peta & Klaster Rawan Kecelakaan:** Visualisasi koordinat titik kecelakaan di seluruh kabupaten/kota Bangka Belitung beserta pengelompokan risiko (`Rawan Tinggi`, `Rawan Sedang`, `Waspada`) dan radius zona rawan.
2. **Data Kecelakaan:** Pencatatan waktu, jenis kecelakaan, tingkat keparahan (`Ringan`, `Sedang`, `Berat`, `Meninggal Dunia`), kronologi, sumber verifikasi, serta ekspor CSV.
3. **Lokasi & Kondisi Jalan:** Pengelolaan titik koordinat (`POINT SRID 4326`) dan catatan kondisi jalan, pencahayaan, serta permukaan aspal.

## Cara Menjalankan di Lokal (Laragon + Node.js)
1. Pastikan **Node.js** dan **Laragon (MySQL 8.4.3)** sudah terpasang.
2. Impor file `backend/database/geolaka_babel.sql` ke **phpMyAdmin** (atau buat database `geolaka_babel` sendiri).
3. Salin `.env.example` menjadi `.env` dan sesuaikan konfigurasi MySQL (`MYSQL_HOST=127.0.0.1`, `MYSQL_USER=root`, `MYSQL_DATABASE=geolaka_babel`).
4. Jalankan perintah berikut di terminal:
   ```bash
   npm install
   npm run dev
   ```
5. Buka `http://localhost:3000` di Google Chrome.
