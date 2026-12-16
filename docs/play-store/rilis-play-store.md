# Panduan rilis ke Google Play

Build rilis dibuat otomatis oleh GitHub Actions setiap push ke `main`:

| Artifact | Isi | Untuk |
|---|---|---|
| `kirimly-debug-apk` | APK debug | Coba fitur, ada saklar "Uji Pro" |
| `kirimly-release-apk` | APK rilis (R8) | Dites di HP sebelum diunggah |
| `kirimly-play-aab` | AAB bertanda tangan + `mapping.txt` | **Diunggah ke Play Console** (muncul setelah langkah 2) |

Setiap build juga diuji jalan di emulator Android 16: aplikasi dibuka, server dan portal dicek, layar diputar. Tangkapan layarnya ada di artifact `kirimly-smoke-test`.

## 1. Buat upload key (sekali saja)

Di komputer yang ada Java (JDK):

```bash
keytool -genkeypair -v -keystore kirimly-upload.jks -alias kirimly-upload \
  -keyalg RSA -keysize 4096 -validity 10000
```

Simpan file `kirimly-upload.jks` dan kata sandinya di tempat aman (mis. password manager), **jangan** masukkan ke repo. Kalau hilang, upload key bisa direset lewat Play Console karena memakai Play App Signing.

Ubah ke base64:

- Linux: `base64 -w0 kirimly-upload.jks > ks.txt`
- macOS: `base64 -i kirimly-upload.jks -o ks.txt`
- Windows (PowerShell): `[Convert]::ToBase64String([IO.File]::ReadAllBytes("kirimly-upload.jks")) > ks.txt`

## 2. Tambahkan secrets di GitHub

Repo → Settings → Secrets and variables → Actions → New repository secret:

| Nama | Isi |
|---|---|
| `KIRIMLY_KEYSTORE_BASE64` | isi `ks.txt` |
| `KIRIMLY_KEYSTORE_PASSWORD` | kata sandi keystore |
| `KIRIMLY_KEY_ALIAS` | `kirimly-upload` |
| `KIRIMLY_KEY_PASSWORD` | kata sandi key |

Lalu Actions → Build Kirimly → Run workflow. Artifact `kirimly-play-aab` akan muncul.

## 3. Tes di HP

Pasang `kirimly-release-apk` dan coba: kirim/terima Android↔Android, iPhone lewat Safari, kirim folder, layar Pro, widget, tombol cepat, Bagikan langsung.

## 4. Play Console

1. Buat aplikasi, nama **Kirimly**, paket `com.kirimly.app`. Biarkan **Play App Signing** aktif.
2. **Uji tertutup dulu** (akun pribadi yang dibuat setelah 13 Nov 2023): minimal **12 penguji** ikut terus-menerus selama **14 hari**, baru bisa mengajukan akses produksi. Unggah build terbaik di hari pertama dan jangan sering diganti.
3. Unggah `.aab` dari artifact `kirimly-play-aab`, beserta `mapping.txt` (untuk membaca laporan crash).
4. **Monetisasi → Produk dalam aplikasi**: buat produk sekali beli `kirimly_pro`, atur harga, aktifkan. Lengkapi profil pembayaran.
5. **Konten aplikasi**:
   - Kebijakan privasi: `https://github.com/edulazycreator-beep/Kirimly/blob/main/docs/privacy-policy.md` (tautan yang sama dengan situs Kirimly). Buka dulu di browser untuk memastikan bisa diakses publik.
   - Keamanan data: isi sesuai `data-safety.md`.
   - Foreground service: pilih **Sinkronisasi data**, alasan dan video sesuai `permissions.md`.
   - Rating konten: kategori Alat (Tools).
6. **Listing**: teks dari `listing.md`, screenshot HP + portal Safari, feature graphic 1024×500.

Setiap rilis baru: cukup push ke `main`, `versionCode` naik otomatis.
