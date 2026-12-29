// Data awal: 20-24 item per resource supaya daftar di aplikasi >= 20 item.
const namaDepan = ['Andi','Budi','Citra','Dewi','Eko','Fajar','Gita','Hadi','Intan','Joko','Kiki','Lestari','Maya','Nanda','Oki','Putri','Rian','Sari','Tono','Umar','Vina','Wawan','Yuni','Zaki'];
const namaBelakang = ['Pratama','Saputra','Wijaya','Santoso','Lestari','Hidayat','Nugroho','Kurniawan'];
const nama = (i) => `${namaDepan[i % namaDepan.length]} ${namaBelakang[i % namaBelakang.length]}`;
const tel = (i) => `0812${String(10000000 + i * 137).slice(0, 8)}`;
const tgl = (i, bulan = 12) => `2026-${String(bulan).padStart(2, '0')}-${String((i % 28) + 1).padStart(2, '0')}`;
const range = (n) => Array.from({ length: n }, (_, i) => i);
const withId = (arr) => arr.map((x, i) => ({ id: i + 1, ...x }));

module.exports = function seed() {
  const tipe = ['Standar', 'Deluxe', 'VIP', 'Ekonomi'];
  return {
    kamar: withId(range(24).map((i) => ({
      nomor: `${100 + Math.floor(i / 8) * 100 + (i % 8) + 1}`,
      harga: [800000, 1000000, 1300000, 1600000][i % 4],
      status: i % 3 === 0 ? 'kosong' : 'terisi',
      foto: `https://picsum.photos/seed/kosku${i + 1}/400/300`,
    }))),
    'tipe-kamar': withId(range(20).map((i) => ({
      nama: `${tipe[i % 4]} ${Math.floor(i / 4) + 1}`,
      ukuran: ['3x3 m', '3x4 m', '4x4 m', '4x5 m'][i % 4],
      deskripsi: ['Kasur, lemari, kamar mandi luar', 'Kasur, lemari, meja, AC', 'Kasur king, AC, kamar mandi dalam, TV', 'Kasur, lemari kecil'][i % 4],
    }))),
    fasilitas: withId(['WiFi', 'AC', 'Kamar mandi dalam', 'Dapur bersama', 'Parkir motor', 'Parkir mobil', 'Laundry', 'CCTV 24 jam', 'Air panas', 'Kasur', 'Lemari', 'Meja belajar', 'Kursi', 'TV kabel', 'Dispenser', 'Kulkas bersama', 'Mesin cuci', 'Penjaga kos', 'Musala', 'Ruang tamu'].map((n) => ({
      nama: n, deskripsi: `Fasilitas ${n} tersedia untuk penghuni kos.`,
    }))),
    penghuni: withId(range(22).map((i) => ({
      nama: nama(i), telepon: tel(i), email: `penghuni${i + 1}@mail.com`, kamar: `${101 + (i % 24)}`.replace(/^(\d)/, '$1'),
    }))),
    kontrak: withId(range(20).map((i) => ({
      penghuni: nama(i), kamar: `${101 + i}`, tanggal_mulai: tgl(i, 1), tanggal_selesai: tgl(i, 12),
    }))),
    tamu: withId(range(20).map((i) => ({
      nama: nama(i + 5), tanggal: tgl(i + 3), keperluan: ['Mengunjungi keluarga', 'Kerja kelompok', 'Mengantar barang', 'Bertamu teman'][i % 4],
    }))),
    tagihan: withId(range(22).map((i) => ({
      penghuni: nama(i), bulan: `2026-${String((i % 12) + 1).padStart(2, '0')}`, jumlah: [800000, 1000000, 1300000, 1600000][i % 4], status: i % 4 === 0 ? 'belum' : 'lunas',
    }))),
    pembayaran: withId(range(20).map((i) => ({
      tagihan: `Tagihan ${i + 1} - ${nama(i)}`, jumlah: [800000, 1000000, 1300000, 1600000][i % 4], tanggal: tgl(i), metode: i % 2 ? 'transfer' : 'tunai',
    }))),
    pengeluaran: withId(['Listrik', 'Air PDAM', 'Internet WiFi', 'Kebersihan', 'Perbaikan atap', 'Ganti lampu', 'Servis AC', 'Gaji penjaga', 'Pajak bumi', 'Cat dinding', 'Perbaikan pintu', 'Beli sapu', 'Tisu toilet', 'Servis pompa', 'Pest control', 'Ganti keran', 'Perbaikan pagar', 'Beli galon', 'Token listrik', 'Peralatan dapur'].map((k, i) => ({
      keterangan: k, jumlah: 50000 + i * 75000, tanggal: tgl(i + 2),
    }))),
    keluhan: withId(range(20).map((i) => ({
      judul: ['AC tidak dingin', 'Lampu kamar mati', 'Air tidak mengalir', 'WiFi lambat', 'Keran bocor', 'Pintu macet'][i % 6],
      deskripsi: `Mohon segera diperbaiki, sudah mengganggu sejak ${i + 1} hari lalu.`,
      status: ['baru', 'diproses', 'selesai'][i % 3], pelapor: nama(i),
    }))),
    pengumuman: withId(range(20).map((i) => ({
      judul: ['Jadwal kebersihan', 'Pembayaran sewa', 'Air mati sementara', 'Tamu dilarang menginap', 'Perawatan AC', 'Jam malam'][i % 6] + ` #${i + 1}`,
      isi: 'Harap seluruh penghuni memperhatikan pengumuman ini dengan baik.', tanggal: tgl(i + 1),
    }))),
    petugas: withId(range(20).map((i) => ({
      nama: nama(i + 9), telepon: tel(i + 50), bidang: ['Listrik', 'Air', 'AC', 'Kebersihan', 'Keamanan'][i % 5],
    }))),
  };
};
