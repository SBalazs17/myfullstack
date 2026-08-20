#!/bin/bash

set -e

cd "$(dirname "$0")/.."

echo "=== MyFullstack frissítése ==="

echo ""
echo "=== Docker image-ek frissítése ==="
docker compose pull

echo ""
echo "=== Docker konténerek indítása ==="
docker compose up -d --build

echo ""
echo "=== Frontend függőségek frissítése ==="
docker compose exec frontend pnpm update

echo ""
echo "=== Docs függőségek frissítése ==="
docker compose exec docs pnpm update

echo ""
echo "=== Laravel függőségek frissítése ==="
docker compose exec php composer update

echo ""
echo "=== Laravel adatbázis migráció ==="
docker compose exec php php artisan migrate --force

echo ""
echo "=== Docker konténerek újraindítása ==="
docker compose up -d --build

echo ""
echo "=== Swagger frissítése ==="
docker compose pull swagger
docker compose up -d swagger

echo ""
echo "=== Frissítés kész ==="
docker compose ps
docker compose down -v