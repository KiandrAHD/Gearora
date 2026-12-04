#!/usr/bin/env bash
set -euo pipefail

# Mirrors the "Prepare private and public deployment packages" step so the
# packaging logic can be verified locally on bash + rsync.

rm -rf deploy
mkdir -p deploy/app deploy/public

rsync -a ./ deploy/app/ \
  --exclude='.git/' \
  --exclude='.github/' \
  --exclude='.docs/' \
  --exclude='node_modules/' \
  --exclude='tests/' \
  --exclude='deploy/' \
  --exclude='.env' \
  --exclude='.env.*' \
  --exclude='storage/' \
  --exclude='public/' \
  --exclude='database/*.sqlite' \
  --exclude='database/*.sqlite-*'

rsync -a public/ deploy/app/public/ \
  --exclude='hot' \
  --exclude='storage/'

rsync -a public/ deploy/public/ \
  --exclude='hot' \
  --exclude='storage/'

mkdir -p deploy/app/storage/app/public
rsync -a storage/app/public/ \
  deploy/app/storage/app/public/

{
  printf 'DirectoryIndex index.php index.html\n\n'
  cat deploy/public/.htaccess
} > deploy/public/.htaccess.tmp
mv deploy/public/.htaccess.tmp deploy/public/.htaccess

cat > deploy/public/index.php <<'PHP'
<?php

use Illuminate\Foundation\Application;
use Illuminate\Http\Request;

define('LARAVEL_START', microtime(true));

$maintenance = __DIR__.'/../gearora-app/storage/framework/maintenance.php';

if (file_exists($maintenance)) {
    require $maintenance;
}

require __DIR__.'/../gearora-app/vendor/autoload.php';

/** @var Application $app */
$app = require_once __DIR__.'/../gearora-app/bootstrap/app.php';

$app->handleRequest(Request::capture());
PHP

for dir in \
  storage/app/private \
  storage/framework/cache/data \
  storage/framework/sessions \
  storage/framework/views \
  storage/logs
do
  mkdir -p "deploy/app/$dir"
  printf '*\n!.gitignore\n' > "deploy/app/$dir/.gitignore"
done

test -f deploy/app/vendor/autoload.php
test -f deploy/app/public/build/manifest.json
test -f deploy/public/build/manifest.json
test -f deploy/public/index.php
test -f deploy/public/.htaccess
test -f deploy/app/storage/app/public/products/backpack-carrier/1-backpack-carrier-1.jpg
test ! -e deploy/public/.env
test ! -e deploy/public/vendor
test ! -e deploy/public/storage
test ! -e deploy/public/hot
test ! -e deploy/app/public/hot
! find deploy/public -type f \( -name '.env' -o -name '*.pem' -o -name '*.key' \) -print -quit | grep -q .
! find deploy/public -type f -name '*.php' ! -path 'deploy/public/index.php' -print -quit | grep -q .
! find deploy/public -iname '*proof*' -print -quit | grep -q .

for dir in \
  deploy/app/storage/app/private \
  deploy/app/storage/app/public \
  deploy/app/storage/framework/cache/data \
  deploy/app/storage/framework/sessions \
  deploy/app/storage/framework/views \
  deploy/app/storage/logs
do
  test -d "$dir"
done

tracked_media=$(git ls-files 'storage/app/public' | grep -v '/.gitignore$' | wc -l)
packaged_media=$(find deploy/app/storage/app/public -type f ! -name '.gitignore' | wc -l)
echo "tracked media: $tracked_media"
echo "packaged media: $packaged_media"
test "$packaged_media" -ge "$tracked_media"

missing=$(comm -23 \
  <(git ls-files 'storage/app/public' | sort) \
  <(find deploy/app/storage/app/public -type f | sed 's#^deploy/app/##' | sort))
if [ -n "$missing" ]; then
  echo "MISSING TRACKED MEDIA:"
  echo "$missing"
  exit 1
fi
test "$tracked_media" -ge 100
echo "all tracked media present in package"

echo "public files: $(find deploy/public -type f | wc -l)"
echo "app files: $(find deploy/app -type f | wc -l)"
grep -q '^DirectoryIndex index.php index.html' deploy/public/.htaccess
grep -q 'gearora-app/vendor/autoload.php' deploy/public/index.php
grep -q 'gearora-app/bootstrap/app.php' deploy/public/index.php
grep -q 'gearora-app/storage/framework/maintenance.php' deploy/public/index.php

echo "ALL PACKAGE CHECKS PASSED"
