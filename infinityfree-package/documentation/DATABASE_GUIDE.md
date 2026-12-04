# Gearora InfinityFree — Database Guide

## Status export

File: `infinityfree-package/database/gearora-infinityfree.sql`

Export dibuat dari database lokal MySQL 8.4.3 menggunakan `mysqldump` lokal dengan:

- schema semua tabel
- data terpilih non-sensitif
- `--single-transaction`
- tanpa trigger, event, procedure, atau routine
- `utf8mb4`
- tanpa credential database

Validasi lokal berhasil di database sementara: 48 tabel, 113 products, 108 product images, 4 roles, 0 users, 0 sessions.

## Data yang diikutkan

- `migrations`
- `roles`, `permissions`, `permission_role`
- `settings`
- `categories`
- `products`, `product_variants`, `product_images`
- `rental_assets`
- `guide_categories`, `equipment_guides`, `guide_sources`
- `trip_recommendation_rules`

## Data yang sengaja tidak diikutkan

- `users`
- `role_user`
- `sessions`
- orders dan order items
- payments, proofs, attempts, webhook events
- deposits, refunds, inspections, charges
- activity logs
- jobs/cache runtime

Alasan: tidak memindahkan akun pribadi, session lama, credential, atau data operasional ke hosting baru.

## Import phpMyAdmin

1. Buat database melalui Control Panel InfinityFree.
2. Buka phpMyAdmin database tersebut.
3. Pilih **Import**.
4. Upload `gearora-infinityfree.sql`.
5. Jalankan import.
6. Pastikan tidak ada error foreign key.
7. Pastikan tabel `migrations` menunjukkan migration project sudah tercatat.

Jangan import ke database produksi yang berisi data penting tanpa backup. Jangan memakai `DROP DATABASE`, `migrate:fresh`, atau reset data.

## Membuat Owner

Aplikasi tidak memasukkan akun default. Buat akun melalui `/daftar`, lalu promosi role lewat phpMyAdmin:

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

Jangan memasukkan password plaintext. Password dibuat melalui form Laravel sehingga hashing memakai aplikasi.

## Data baru setelah deployment

Customer membuat akun melalui form register. Admin mengelola katalog, inventory, guide, rental, sales, dan pembayaran dari dashboard. Backup phpMyAdmin sebelum perubahan besar.

## Perubahan schema berikutnya

Karena server tanpa Artisan:

1. Buat migration dan uji di lokal.
2. Jalankan migration pada database validasi lokal kosong.
3. Buat SQL incremental yang hanya mengubah schema/data yang perlu.
4. Backup database InfinityFree.
5. Import SQL incremental lewat phpMyAdmin.
6. Upload source dan `vendor` yang cocok.
7. Catat migration yang sudah diterapkan.

Jangan mengedit migration lama yang sudah diterapkan di production.
