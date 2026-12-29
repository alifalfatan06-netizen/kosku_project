# KosKu Backend (REST API)

API untuk aplikasi Flutter KosKu: login token (JWT) + CRUD 12 resource. Data awal (20-24 item per resource) dibuat otomatis.

## Akun login bawaan
- Email: `admin@kosku.com`
- Password: `admin123`

(Bisa diganti lewat environment variable `ADMIN_EMAIL` dan `ADMIN_PASSWORD`.)

## Jalankan lokal (untuk tes)
```
cd kosku_backend
npm install
npm start
```
Server jalan di `http://localhost:3000`. Untuk tugas besar, API **wajib di-hosting** dengan URL publik (lihat bawah).

## Hosting gratis (contoh: Render.com)
1. Upload folder ini ke repo GitHub.
2. Di Render: New > Web Service > pilih repo.
3. Build Command: `npm install`  |  Start Command: `npm start`
4. Environment: tambahkan `JWT_SECRET` (isi bebas, panjang) dan, jika mau, `ADMIN_EMAIL`, `ADMIN_PASSWORD`.
5. Setelah deploy, URL-nya misalnya `https://kosku-api.onrender.com`.
6. Di Flutter, isi `AppConfig.baseUrl = 'https://kosku-api.onrender.com/api'`.

Catatan: paket gratis akan "tidur" jika lama tidak dipakai (request pertama bisa lambat ~30-60 detik),
dan penyimpanan lokal bisa hilang saat service restart/redeploy. Buka API sebelum demo dan cek login dulu.
Jika `data.json` dan foto perlu permanen, pasang Persistent Disk lalu set `DATA_FILE` dan `UPLOAD_DIR`
ke path pada disk tersebut.

## Endpoint
Semua endpoint selain login butuh header `Authorization: Bearer <token>`. Respons list: `{ "data": [...] }`.

| Method | URL | Keterangan |
| --- | --- | --- |
| POST | `/api/login` | body `{email, password}` -> `{token}` |
| POST | `/api/upload/foto-kamar` | Upload multipart field `foto` (JPG/PNG/GIF/WebP, maks. 5 MB), butuh token; respons `{ "data": { "foto": "URL" } }` |
| GET | `/uploads/{nama-file}` | Mengambil foto kamar yang sudah diunggah |
| GET | `/api/{resource}` | daftar |
| GET | `/api/{resource}/{id}` | detail |
| POST | `/api/{resource}` | tambah |
| PUT | `/api/{resource}/{id}` | ubah |
| DELETE | `/api/{resource}/{id}` | hapus |
| POST | `/api/reset` | kembalikan data awal |

Resource dan field:

| Resource | Field |
| --- | --- |
| kamar | nomor, harga, status, foto |
| tipe-kamar | nama, ukuran, deskripsi |
| fasilitas | nama, deskripsi |
| penghuni | nama, telepon, email, kamar |
| kontrak | penghuni, kamar, tanggal_mulai, tanggal_selesai |
| tamu | nama, tanggal, keperluan |
| tagihan | penghuni, bulan, jumlah, status |
| pembayaran | tagihan, jumlah, tanggal, metode |
| pengeluaran | keterangan, jumlah, tanggal |
| keluhan | judul, deskripsi, status, pelapor |
| pengumuman | judul, isi, tanggal |
| petugas | nama, telepon, bidang |
