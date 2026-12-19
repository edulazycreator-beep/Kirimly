# Catatan landing page Kirimly

## Struktur (desain ulang Des 2026, tema aplikasi)
- `docs/index.html` — satu halaman: hero (mockup HP + kartu QR), fakta (0 unggahan / SHA-256 / 2 bahasa / tanpa akun), `#cara-kerja` 3 langkah, `#fitur` 6 kartu, `#aplikasi` galeri 3 layar dengan tab, `#perangkat` 3 kartu + catatan privasi, `#faq` (details/summary), CTA + footer.
- `docs/assets/styles.css` — token warna dari aplikasi: `--bg #040404`, `--text #EFEDEF`, `--dim`, aksen `#A3CFFF`, kartu garis 1px sudut nyaris tajam, tombol pil. Font `Host Grotesk` (`@font-face` dari `assets/host-grotesk.woff2`).
- `docs/assets/main.js` — menu mobile, tab galeri, tahun footer.
- Aset: `app-kirim.webp`, `app-terima.webp`, `app-riwayat.webp` (688×1508), `qr.svg`, `favicon.svg`.

## Pelajaran
- Mockup hero buatan tangan tidak mewakili aplikasi → gunakan tangkapan layar asli (potong status bar, simpan WebP) di hero dan galeri.
- Klaim privasi yang menyamaratakan transfer tidak akurat → bedakan enkripsi Android ↔ Android dari koneksi browser iPhone/Mac lokal yang belum terenkripsi; anjurkan Wi-Fi tepercaya.
- Fitur folder dan pencarian tidak gratis → beri label PRO dalam konten dan FAQ.
- Ikon menu mobile tidak menjadi X karena `.sr-only` adalah anak pertama → target garis pertama dengan `.nav-toggle-bar:nth-child(2)`.
- Gambar tampak "terpotong/tertarik" di galeri & hero → atribut `width`/`height` HTML bertabrakan dengan CSS yang hanya mengatur `width`; selalu tambahkan `height: auto` pada aturan CSS gambar.
- Kartu QR hero menumpuk ponsel di layar HP → sembunyikan (`.qr-card { display:none }`) di mobile, hanya tampil di ≥ 960px dalam baris flex.
- Label teks di hero-meta pecah 2 baris di HP sempit → turunkan ukuran (13.5/12.5px) dan `gap` 12px, jangan paksa satu baris.
- Workspace runner bisa ter-reset setelah lama idle → commit & push segera setelah verifikasi supaya hasil tidak hilang; perbaikan teks berikutnya bisa lewat `github_edit_file`.

## Ikon merek (identitas aplikasi)
- Sumber tunggal: `app/src/main/res/drawable/ic_launcher_foreground.xml` (paper plane, Midnight Mono) + `values/colors.xml` `ic_launcher_background #000000`.
- Warna: badan `#F9F8F9`, lipatan `#8C8C8B`, garis angin `#5C5C5C`. Jangan menggambar ulang bentuk lain — situs harus memakai mark yang sama dengan launcher.
- Turunan di `docs/assets/`: `icon.svg` (dipakai favicon + logo nav/footer, 26px), `icon-180.png` (apple-touch), `icon-192.png` (manifest), `icon-512.png`, `og.png` 1200×630 (ikon + "Kirimly" + "Kirim file antarperangkat tanpa internet").
- Domain kanonik: `https://kirimly.9droid.my.id/` (lihat `docs/CNAME`); semua URL absolut di meta og/twitter/canonical memakai domain ini.

## Verifikasi lokal
- Jalankan `python3 -m http.server 8765 --directory docs` dari akar repo, lalu buka `http://localhost:8765`.
- `node --check docs/assets/main.js` untuk sintaks interaksi.
- Cek di `runner__browse`: mobile (menu → X, tab galeri, FAQ) dan desktop; tidak ada scroll horizontal.

## Hosting & cache
- Domain `kirimly.9droid.my.id` lewat **Cloudflare** (proxy) di depan GitHub Pages. Saat deploy, edge Cloudflare bisa menyimpan 404/versi rusak untuk file `/assets/*` → halaman tampil tanpa CSS di sebagian wilayah. Solusi cepat: Cloudflare → Caching → Purge Everything.
- `docs/index.html` dan `docs/privacy/index.html` adalah **hasil build**: CSS, JS, font, ikon, dan screenshot ditanam langsung (data URI) supaya halaman tetap rapi walau `/assets` gagal dimuat di jaringan/edge tertentu.
- Sumbernya di `docs/_src/` (diabaikan Jekyll). Edit `docs/_src/*.html` atau `docs/assets/*`, lalu jalankan `python3 tools/build-site.py`. Jangan edit `docs/index.html` langsung.
