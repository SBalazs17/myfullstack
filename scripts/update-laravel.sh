#!/bin/bash

set -e

cd "$(dirname "$0")/.."

echo "=== Laravel major frissítés ==="

read -p "Biztosan Laravel major verziót szeretnél frissíteni? [y/N] " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "Laravel major frissítés megszakítva."
    exit 0
fi

read -p "Cél Laravel major verzió (pl. 14): " version

if [[ ! "$version" =~ ^[0-9]+$ ]]; then
    echo "Hibás verziószám."
    exit 1
fi

echo ""
echo "=== Előzetes kompatibilitási ellenőrzés ==="

docker compose exec php composer require \
    "laravel/framework:^${version}.0" \
    -W \
    --dry-run

echo ""
read -p "Az ellenőrzés sikeres. Folytatod a tényleges frissítést? [y/N] " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "Laravel major frissítés megszakítva."
    exit 0
fi

echo ""
echo "=== Laravel frissítése ==="

docker compose exec php composer require \
    "laravel/framework:^${version}.0" \
    -W

echo ""
echo "=== Cache törlése ==="

docker compose exec php php artisan optimize:clear

echo ""
echo "=== Migrációk ==="

docker compose exec php php artisan migrate --force

echo ""
echo "=== Új Laravel verzió ==="

docker compose exec php php artisan --version

echo ""
echo "=== Laravel major frissítés kész ==="