# Gearora InfinityFree — Panduan Deployment

## Status package

Package berasal dari branch `main`. Semua dependency PHP dan asset frontend sudah dibuat lokal. Server InfinityFree tidak memerlukan Composer, npm, SSH, atau Artisan.

Package upload:

```text
infinityfree-package/htdocs/
```

Jangan upload `node_modules/`, `.git/`, file `.env` ke Git, atau folder deployment lama.

## 1. Siapkan akun InfinityFree

1. Buka `https://app.infinityfree.com/`.
2. Login ke akun InfinityFree.
3. Buat atau buka hosting account untuk `gearora.infinityfreeapp.com`.
4. Buka **Control Panel**.
5. Buka **MySQL Databases**.
6. Buat database bila belum ada. Catat persis:
   - MySQL hostname
   - database name
   - username
   - password
7. Nilai target di package mengikuti data yang diberikan:
   - `DB_HOST=sql205.infinityfree.com`
   - `DB_DATABASE=if0_43519406_gearora`
   - `DB_USERNAME=if0_43519406`

Jika Control Panel menampilkan nilai berbeda, pakai nilai Control Panel. Jangan tebak hostname.

## 2. Atur PHP dan SSL

1. Di Control Panel, buka pengaturan PHP.
2. Pilih PHP `8.4` jika tersedia. Laravel 12 membutuhkan PHP `^8.2`.
3. Aktifkan SSL untuk domain/subdomain.
4. Tunggu status SSL aktif.
5. Gunakan URL `https://gearora.infinityfreeapp.com`.

Free Hosting InfinityFree dapat membatasi pilihan versi PHP. Jangan memakai PHP di bawah 8.2.

## 3. Upload aplikasi

1. Buka **File Manager** dari Control Panel, atau sambungkan FileZilla.
2. Buka folder `htdocs` akun tersebut.
3. Hapus file placeholder bawaan hanya jika tidak dibutuhkan.
4. Upload **isi** folder lokal `infinityfree-package/htdocs/` ke `htdocs` server.
5. Hasil akhir harus seperti ini:

```text
htdocs/
├── .env
├── .env.infinityfree.example
├── .htaccess
├── app/
├── bootstrap/
├── config/
├── database/
├── public/
│   ├── .htaccess
│   ├── build/
│   ├── images/
│   └── index.php
├── resources/
├── routes/
├── storage/
├── vendor/
├── artisan
├── composer.json
└── composer.lock
```

Upload file tersembunyi juga. Di FileZilla, aktifkan **Force showing hidden files** bila `.env` atau `.htaccess` tidak terlihat.

## 4. Isi `.env`

Package sudah menyediakan `.env` dengan `APP_KEY` project yang dipertahankan. Jangan mengganti `APP_KEY`.

Di File Manager, buka `htdocs/.env`, lalu:

1. Ganti `DB_PASSWORD=CHANGE_ME` dengan password MySQL asli.
2. Cocokkan `DB_HOST`, `DB_DATABASE`, dan `DB_USERNAME` dengan Control Panel.
3. Pastikan tetap:

```dotenv
APP_ENV=production
APP_DEBUG=false
APP_URL=https://gearora.infinityfreeapp.com
SESSION_DRIVER=file
CACHE_STORE=file
QUEUE_CONNECTION=sync
FILESYSTEM_DISK=public
SESSION_SECURE_COOKIE=true
```

Jangan menyalin API secret Midtrans ke repository. Isi `MIDTRANS_SERVER_KEY` dan `MIDTRANS_CLIENT_KEY` hanya melalui File Manager jika gateway memang akan digunakan.

## 5. Import database

1. Buka phpMyAdmin dari Control Panel.
2. Pilih database InfinityFree yang benar.
3. Buka menu **Import**.
4. Pilih `infinityfree-package/database/gearora-infinityfree.sql`.
5. Jalankan import.
6. Tunggu sampai selesai tanpa menutup halaman.
7. Pastikan tabel `migrations`, `roles`, `products`, `product_variants`, `product_images`, `rental_assets`, `users`, dan tabel lain terlihat.

Dump ini berisi schema semua tabel dan data non-sensitif terpilih: katalog, gambar produk, inventory, guide demo, aturan trip, roles/permissions, settings, dan migrations.

Dump tidak berisi akun, session, orders, payments, payment proofs, webhook events, activity logs, atau data operasional personal. Karena itu, daftar akun produksi harus dibuat setelah import.

Lihat `DATABASE_GUIDE.md` untuk detail dan langkah membuat Owner.

## 6. Buat akun customer dan Owner

1. Buka `https://gearora.infinityfreeapp.com/daftar`.
2. Daftarkan akun operator dengan email yang dikuasai.
3. Buka phpMyAdmin dan jalankan SQL promosi sesuai ID user dan role Owner. Jangan menaruh password plaintext di SQL.

```sql
SELECT id, name, email FROM users WHERE email = 'EMAIL_OPERATOR';
SELECT id, name FROM roles WHERE name = 'owner';

INSERT INTO role_user (role_id, user_id)
SELECT r.id, u.id
FROM roles r
JOIN users u ON u.email = 'EMAIL_OPERATOR'
WHERE r.name = 'owner'
  AND NOT EXISTS (
      SELECT 1 FROM role_user ru
      WHERE ru.role_id = r.id AND ru.user_id = u.id
  );
```

Hapus atau nonaktifkan akun operator yang tidak dipakai. Jangan membagikan password Owner.

## 7. Uji website

Uji berurutan:

1. `https://gearora.infinityfreeapp.com/`
2. `https://gearora.infinityfreeapp.com/katalog`
3. `https://gearora.infinityfreeapp.com/panduan`
4. `https://gearora.infinityfreeapp.com/masuk`
5. `https://gearora.infinityfreeapp.com/admin/login`
6. Login Owner.
7. Buka katalog admin, upload satu gambar kecil JPG/PNG/WEBP.
8. Buka kembali URL gambar.
9. Uji checkout transfer tanpa mengirim pembayaran nyata.
10. Uji endpoint Midtrans hanya setelah webhook URL dan credential benar.

## 8. Error 403

- Pastikan file `.htaccess` ada di `htdocs/` dan `public/.htaccess` ada.
- Pastikan `mod_rewrite` tersedia.
- Pastikan permission folder dapat dibaca web server.
- Jangan menaruh aplikasi di `htdocs/infinityfree-package/` atau `htdocs/gearora_app/`.
- Clear cache browser dan coba URL HTTPS.

## 9. Error 404

- Pastikan URL memakai domain root, bukan `/public`.
- Pastikan `htdocs/.htaccess` memakai rule `/public/$1`.
- Pastikan `public/index.php`, `public/build/manifest.json`, dan `public/.htaccess` ada.
- Pastikan route yang diuji memang ada.

## 10. Error 500

- Pastikan PHP `8.2+`.
- Pastikan `.env` memiliki `APP_KEY` yang sama dengan package.
- Pastikan `APP_DEBUG=false` tetap dipakai setelah diagnosis.
- Cek `storage/logs/laravel.log` melalui File Manager.
- Cek error log di Control Panel.
- Pastikan folder `storage/` dan `bootstrap/cache/` writable.
- Pastikan `vendor/autoload.php` ada.
- Pastikan extension PHP production tersedia: PDO/MySQL, mbstring, XML, cURL, GD, ZIP, OpenSSL, fileinfo.
- Jangan menjalankan `php artisan` di server karena SSH/CLI tidak tersedia.

## 11. Database connection error

- Host database InfinityFree bukan otomatis `127.0.0.1` atau `localhost`.
- Gunakan hostname dari **MySQL Databases**.
- Database name dan username biasanya memiliki prefix account, misalnya `if0_...`.
- Password bersifat case-sensitive.
- Pastikan database sudah dibuat sebelum import.
- Pastikan phpMyAdmin dan `.env` memakai database yang sama.

## 12. Upload dan storage

`storage:link` tidak diperlukan. Root `.htaccess` memetakan:

```text
/storage/... -> /storage/app/public/...
```

Aplikasi juga memiliki route `/media/{path}` untuk menyajikan gambar publik tanpa symbolic link. Hanya ekstensi JPG, JPEG, PNG, dan WEBP yang diizinkan route tersebut. File pembayaran, inspeksi, dan bukti refund tetap memakai disk private dan tidak boleh diberi URL publik.

## 13. Batasan InfinityFree

- Tidak ada SSH, Composer, npm, atau Artisan server.
- Tidak ada queue worker persisten. Package memakai `QUEUE_CONNECTION=sync`.
- Scheduler tidak berjalan otomatis. Perintah scheduled perlu dijalankan manual atau dipindahkan ke hosting ber-Cron.
- WebSockets/Reverb tidak tersedia.
- Symlink tidak tersedia. Storage memakai rewrite/controller.
- Email Free Hosting tidak diasumsikan tersedia. Default `MAIL_MAILER=log`; gunakan SMTP eksternal bila fitur email ditambahkan.
- Midtrans memerlukan akses outbound, credential benar, HTTPS, dan webhook URL publik. Status gateway tidak dianggap berhasil sebelum diuji di domain.

## 14. Keamanan setelah upload

1. Jangan upload `.git/` atau `node_modules/`.
2. Jangan mengaktifkan `APP_DEBUG`.
3. Jangan membuka folder `storage/logs`, `app`, `config`, atau `vendor` melalui URL.
4. Hapus file diagnostic seperti `phpinfo.php` setelah digunakan.
5. Simpan backup database sebelum perubahan schema.
6. Untuk perubahan schema berikutnya, lakukan migration lokal, export SQL incremental, lalu import manual. Jangan memakai `migrate:fresh` di production.
