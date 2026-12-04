# Gearora — InfinityFree Production Package

Package deployment manual untuk Gearora Laravel 12 pada InfinityFree Free Hosting.

## Isi

- `htdocs/` — seluruh aplikasi Laravel, siap upload ke folder `htdocs` InfinityFree.
- `database/gearora-infinityfree.sql` — schema plus data katalog non-sensitif terpilih.
- `documentation/DEPLOYMENT_GUIDE.md` — panduan upload dan konfigurasi berbahasa Indonesia.
- `documentation/DATABASE_GUIDE.md` — panduan import dan akun Owner.
- `documentation/TROUBLESHOOTING.md` — diagnosis error umum dan batasan hosting.

## Build lokal

- Composer: `composer install --no-dev --optimize-autoloader`
- Platform: `composer check-platform-reqs --no-dev`
- Frontend: `npm install`, lalu `npm run build`
- PHP runtime target: `8.2+`; InfinityFree free hosting saat package dibuat menyediakan PHP 8.4.

## Upload

Upload **isi** `htdocs/` ke `htdocs/` account InfinityFree. Jangan upload `node_modules/`, `.git/`, atau nested folder package.

## Credential

`htdocs/.env` berisi APP_KEY project yang dipertahankan dan `DB_PASSWORD=CHANGE_ME`. Ganti password DB hanya di server. Jangan commit `.env`.

## Catatan penting

- Jangan menjalankan reset database.
- Jangan mengganti APP_KEY.
- Jangan klaim server sudah teruji sebelum upload manual selesai.
- Scheduler, queue worker persisten, WebSockets, SSH, Composer, npm, dan Artisan server tidak tersedia pada workflow Free Hosting.
