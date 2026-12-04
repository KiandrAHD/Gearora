# Gearora InfinityFree — Troubleshooting

## Quick diagnosis

| Gejala | Cek utama | Tindakan |
|---|---|---|
| 403 Forbidden | `.htaccess`, lokasi upload | Pastikan file ada langsung di `htdocs/`; upload isi folder, bukan folder pembungkus |
| 404 untuk semua route | root rewrite | Pastikan `htdocs/.htaccess` dan `public/.htaccess` ada |
| 500 saat boot | `.env`, PHP, vendor | Cek `APP_KEY`, PHP 8.2+, `vendor/autoload.php`, dan log |
| SQLSTATE connection refused | DB host/credential | Salin nilai persis dari Control Panel MySQL |
| CSS/JS hilang | Vite build | Pastikan `public/build/manifest.json` dan `public/build/assets/` ada |
| Gambar upload 404 | storage rewrite | Pastikan `storage/app/public/...` ada dan rule storage berada sebelum catch-all |
| Login/session gagal | session folder | Pastikan `SESSION_DRIVER=file`, `storage/framework/sessions` writable, HTTPS aktif |
| Midtrans gagal | credential/webhook | Isi credential valid, gunakan URL HTTPS publik, cek signature dan mode sandbox/production |

## Error 403

- Domain harus menunjuk ke account yang benar.
- Folder aplikasi harus langsung di `htdocs/`.
- Jangan memakai struktur `htdocs/infinityfree-package/htdocs/`.
- Pastikan File Manager menampilkan file tersembunyi.
- Jangan mengubah `public/.htaccess` Laravel.

## Error 404

- Root `.htaccess` harus memiliki:

```apache
RewriteRule ^storage/(.*)$ /storage/app/public/$1 [END]
RewriteRule (.*) /public/$1 [L]
```

- Uji `/`, `/katalog`, dan file `/public/build/manifest.json`.
- Jika `/public/...` terlihat di URL browser, jangan mengubah URL manual; root rewrite belum aktif benar.

## Error 500

1. Tetap gunakan `APP_DEBUG=false` di internet.
2. Baca `htdocs/storage/logs/laravel.log` melalui File Manager.
3. Cek error log hosting.
4. Cek PHP version dan extension.
5. Cek `APP_KEY` tidak kosong dan tidak berubah.
6. Cek permission `storage/` dan `bootstrap/cache/`.
7. Cek `vendor/autoload.php`.
8. Hapus cache file runtime hanya setelah backup log.

Jangan menampilkan stack trace kepada pengunjung.

## Database error

Pastikan:

```dotenv
DB_CONNECTION=mysql
DB_HOST=HOST_DARI_CONTROL_PANEL
DB_PORT=3306
DB_DATABASE=NAMA_DATABASE_DARI_CONTROL_PANEL
DB_USERNAME=USERNAME_DARI_CONTROL_PANEL
DB_PASSWORD=PASSWORD_DARI_CONTROL_PANEL
```

`DB_HOST=localhost` tidak boleh diasumsikan untuk InfinityFree.

## Upload file

Public image upload:

```text
htdocs/storage/app/public/products/...
htdocs/storage/app/public/guide-covers/...
htdocs/storage/app/public/guide-inline/...
```

Private payment/inspection upload tidak boleh disalin ke `public/`. Aplikasi menyajikannya melalui authorization atau download admin.

## Midtrans

- Sandbox: `MIDTRANS_IS_PRODUCTION=false`.
- Production: `MIDTRANS_IS_PRODUCTION=true` dan gunakan Server Key production.
- `MIDTRANS_FAKE=false` wajib pada production.
- Set notification URL ke:

```text
https://gearora.infinityfreeapp.com/api/payments/midtrans/notification
```

- Pastikan SSL aktif sebelum mendaftarkan webhook.

## Fitur yang tidak berjalan otomatis

- `php artisan schedule:run`: tidak ada Cron gratis yang diasumsikan.
- `php artisan queue:work`: worker persisten tidak tersedia; gunakan `QUEUE_CONNECTION=sync`.
- WebSockets/Reverb: server WebSocket tidak tersedia.
- `storage:link`: symlink tidak tersedia; rewrite/controller sudah disiapkan.
- Composer/npm/Artisan server: jalankan hanya lokal.

## Security checklist

- `APP_DEBUG=false`
- HTTPS aktif
- `SESSION_SECURE_COOKIE=true`
- `APP_KEY` tidak berubah
- Tidak ada `.git/` atau `node_modules/`
- Tidak ada API key asli di Git
- Tidak ada file `phpinfo.php` setelah diagnosis
- URL `.env`, `app/`, `config/`, `vendor/`, `storage/logs/` tidak mengembalikan isi file
