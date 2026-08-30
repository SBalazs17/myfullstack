#!/bin/bash

set -e

cd "$(dirname "$0")/.."

echo "=== Laravel major frissítés ==="

echo ""
echo "Jelenlegi Laravel verzió:"
docker compose exec php php artisan --version

echo ""
read -p "Biztosan Laravel major verziót szeretnél frissíteni? [y/N] " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "Laravel major frissítés megszakítva."
    exit 0
fi

echo ""
read -p "Cél Laravel major verzió (pl. 13): " target_version

if ! [[ "$target_version" =~ ^[0-9]+$ ]]; then
    echo "Hiba: csak számot adj meg."
    exit 1
fi

echo ""
echo "=== Biztonsági mentés készítése ==="

cp backend/composer.json backend/composer.json.backup
cp backend/composer.lock backend/composer.lock.backup

echo "Mentés elkészült."

echo ""
echo "=== Laravel verzió beállítása ==="

docker compose exec php composer require \
    "laravel/framework:^${target_version}.0" \
    --no-update

echo ""
echo "=== Laravel dependency-k frissítése ==="

if docker compose exec php composer update -W; then

    echo ""
    echo "=== Composer frissítés sikeres ==="

else

    echo ""
    echo "=== HIBA: A Laravel frissítés nem kompatibilis ==="
    echo "Az eredeti Composer fájlok visszaállítása..."

    mv backend/composer.json.backup backend/composer.json
    mv backend/composer.lock.backup backend/composer.lock

    echo ""
    echo "Eredeti verzió visszaállítva."

    exit 1
fi

rm -f backend/composer.json.backup
rm -f backend/composer.lock.backup

echo ""
echo "=== Laravel verzió ellenőrzése ==="

docker compose exec php php artisan --version

echo ""
echo "=== Cache törlése ==="

docker compose exec php php artisan optimize:clear

echo ""
echo "=== Migrációk ==="

docker compose exec php php artisan migrate --force

echo ""
echo "=== Laravel major frissítés kész ==="

docker compose ps