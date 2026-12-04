# Catatan landing page Kirimly

## Pelajaran
- Mockup hero buatan tangan tidak mewakili aplikasi → gunakan tangkapan layar asli (potong status bar, simpan WebP) di hero dan galeri.
- Klaim privasi yang menyamaratakan transfer tidak akurat → bedakan enkripsi Android ↔ Android dari koneksi browser iPhone/Mac lokal yang belum terenkripsi; anjurkan Wi-Fi tepercaya.
- Fitur folder dan pencarian tidak gratis → beri label PRO dalam konten dan FAQ.
- Ikon menu mobile tidak menjadi X karena `.sr-only` adalah anak pertama → target garis pertama dengan `.nav-toggle-bar:nth-child(2)`.

## Verifikasi lokal
- Jalankan `python3 -m http.server 8765 --directory docs` dari akar repo, lalu buka `http://localhost:8765`.
- `node --check docs/assets/main.js` untuk sintaks interaksi.
