// KosKu REST API - login token (JWT) + CRUD 12 resource.
// Penyimpanan: file data.json (dibuat otomatis dengan data awal).
const express = require('express');
const cors = require('cors');
const jwt = require('jsonwebtoken');
const multer = require('multer');
const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const seed = require('./seed');

const PORT = process.env.PORT || 3000;
const JWT_SECRET = process.env.JWT_SECRET || 'kosku-rahasia-ganti-di-hosting';
const DATA_FILE = process.env.DATA_FILE || path.join(__dirname, 'data.json');
const UPLOAD_DIR = process.env.UPLOAD_DIR || path.join(__dirname, 'uploads');
const ALLOWED_IMAGE_EXTENSIONS = new Set(['.jpg', '.jpeg', '.png', '.gif', '.webp']);

fs.mkdirSync(UPLOAD_DIR, { recursive: true });

// ---- Akun login bawaan (bisa diganti lewat environment variable) ----
const ADMIN_EMAIL = process.env.ADMIN_EMAIL || 'admin@kosku.com';
const ADMIN_PASSWORD = process.env.ADMIN_PASSWORD || 'admin123';

// Resource -> field yang boleh disimpan (whitelist).
const RESOURCES = {
  kamar: ['nomor', 'harga', 'status', 'foto'],
  'tipe-kamar': ['nama', 'ukuran', 'deskripsi'],
  fasilitas: ['nama', 'deskripsi'],
  penghuni: ['nama', 'telepon', 'email', 'kamar'],
  kontrak: ['penghuni', 'kamar', 'tanggal_mulai', 'tanggal_selesai'],
  tamu: ['nama', 'tanggal', 'keperluan'],
  tagihan: ['penghuni', 'bulan', 'jumlah', 'status'],
  pembayaran: ['tagihan', 'jumlah', 'tanggal', 'metode'],
  pengeluaran: ['keterangan', 'jumlah', 'tanggal'],
  keluhan: ['judul', 'deskripsi', 'status', 'pelapor'],
  pengumuman: ['judul', 'isi', 'tanggal'],
  petugas: ['nama', 'telepon', 'bidang'],
};
const NUMERIC = new Set(['harga', 'jumlah']);

// ---- Database sederhana berbasis file ----
let db;
function save() { fs.writeFileSync(DATA_FILE, JSON.stringify(db, null, 2)); }
function load() {
  if (fs.existsSync(DATA_FILE)) {
    try { db = JSON.parse(fs.readFileSync(DATA_FILE, 'utf8')); return; } catch (_) { /* seed ulang */ }
  }
  db = seed();
  save();
}
load();

function pick(name, body) {
  const out = {};
  for (const f of RESOURCES[name]) {
    if (body[f] === undefined) continue;
    out[f] = NUMERIC.has(f) ? Number(body[f]) || 0 : String(body[f]);
  }
  return out;
}

function detectImageExtension(buffer) {
  if (buffer.length >= 3 && buffer[0] === 0xff && buffer[1] === 0xd8 && buffer[2] === 0xff) {
    return '.jpg';
  }
  if (
    buffer.length >= 8 &&
    buffer.subarray(0, 8).equals(Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]))
  ) {
    return '.png';
  }
  if (buffer.length >= 12 && buffer.toString('ascii', 0, 4) === 'RIFF' && buffer.toString('ascii', 8, 12) === 'WEBP') {
    return '.webp';
  }
  if (buffer.length >= 6 && /^GIF8[79]a$/.test(buffer.toString('ascii', 0, 6))) {
    return '.gif';
  }
  return null;
}

const app = express();
app.set('trust proxy', 1);
app.use(cors());
app.use(express.json());
app.use('/uploads', express.static(UPLOAD_DIR, {
  setHeaders: (res) => res.setHeader('X-Content-Type-Options', 'nosniff'),
}));

const photoUpload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 5 * 1024 * 1024, files: 1 },
  fileFilter: (_req, file, callback) => {
    const extension = path.extname(file.originalname).toLowerCase();
    callback(null, ALLOWED_IMAGE_EXTENSIONS.has(extension));
  },
});

app.get('/', (_req, res) => res.json({ message: 'KosKu API aktif', docs: 'POST /api/login lalu pakai Bearer token' }));

// ---- LOGIN ----
app.post('/api/login', (req, res) => {
  const { email, password } = req.body || {};
  if (!email || !password) return res.status(422).json({ message: 'Email dan password wajib diisi' });
  const okEmail = email === ADMIN_EMAIL;
  const a = crypto.createHash('sha256').update(String(password)).digest();
  const b = crypto.createHash('sha256').update(ADMIN_PASSWORD).digest();
  if (!okEmail || !crypto.timingSafeEqual(a, b)) {
    return res.status(401).json({ message: 'Email atau password salah' });
  }
  const token = jwt.sign({ email }, JWT_SECRET, { expiresIn: '7d' });
  res.json({ message: 'Login berhasil', token, user: { email, nama: 'Admin KosKu' } });
});

// ---- Middleware token Bearer ----
function auth(req, res, next) {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : null;
  if (!token) return res.status(401).json({ message: 'Token tidak ditemukan' });
  try { req.user = jwt.verify(token, JWT_SECRET); next(); }
  catch (_) { res.status(401).json({ message: 'Token tidak valid atau kedaluwarsa' }); }
}

app.post('/api/upload/foto-kamar', auth, (req, res) => {
  photoUpload.single('foto')(req, res, (error) => {
    if (error instanceof multer.MulterError) {
      const tooLarge = error.code === 'LIMIT_FILE_SIZE';
      return res.status(tooLarge ? 413 : 400).json({
        message: tooLarge ? 'Ukuran foto maksimal 5 MB.' : 'Upload foto tidak valid.',
      });
    }
    if (error) {
      console.error('Gagal memproses upload foto:', error);
      return res.status(500).json({ message: 'Gagal memproses foto.' });
    }
    if (!req.file) {
      return res.status(415).json({ message: 'Pilih foto JPG, PNG, GIF, atau WebP.' });
    }

    const extension = detectImageExtension(req.file.buffer);
    if (!extension) {
      return res.status(415).json({ message: 'File yang dipilih bukan gambar yang valid.' });
    }

    const filename = `${crypto.randomBytes(16).toString('hex')}${extension}`;
    fs.writeFile(path.join(UPLOAD_DIR, filename), req.file.buffer, (writeError) => {
      if (writeError) {
        console.error('Gagal menyimpan foto kamar:', writeError);
        return res.status(500).json({ message: 'Foto gagal disimpan.' });
      }
      const foto = `${req.protocol}://${req.get('host')}/uploads/${filename}`;
      return res.status(201).json({ data: { foto } });
    });
  });
});

// ---- CRUD generik untuk 12 resource ----
for (const name of Object.keys(RESOURCES)) {
  const base = `/api/${name}`;
  const list = () => db[name];

  app.get(base, auth, (_req, res) => res.json({ data: list() }));

  app.get(`${base}/:id`, auth, (req, res) => {
    const item = list().find((x) => x.id === Number(req.params.id));
    if (!item) return res.status(404).json({ message: 'Data tidak ditemukan' });
    res.json({ data: item });
  });

  app.post(base, auth, (req, res) => {
    const data = pick(name, req.body || {});
    const id = list().reduce((m, x) => Math.max(m, x.id), 0) + 1;
    const item = { id, ...data };
    list().push(item);
    save();
    res.status(201).json({ message: 'Data berhasil ditambahkan', data: item });
  });

  app.put(`${base}/:id`, auth, (req, res) => {
    const item = list().find((x) => x.id === Number(req.params.id));
    if (!item) return res.status(404).json({ message: 'Data tidak ditemukan' });
    Object.assign(item, pick(name, req.body || {}));
    save();
    res.json({ message: 'Data berhasil diubah', data: item });
  });

  app.delete(`${base}/:id`, auth, (req, res) => {
    const i = list().findIndex((x) => x.id === Number(req.params.id));
    if (i < 0) return res.status(404).json({ message: 'Data tidak ditemukan' });
    list().splice(i, 1);
    save();
    res.json({ message: 'Data berhasil dihapus' });
  });
}

// Kembalikan semua data ke data awal (butuh token).
app.post('/api/reset', auth, (_req, res) => { db = seed(); save(); res.json({ message: 'Data dikembalikan ke awal' }); });

app.use((_req, res) => res.status(404).json({ message: 'Endpoint tidak ditemukan' }));

app.listen(PORT, () => console.log(`KosKu API berjalan di port ${PORT}`));
