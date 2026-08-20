#!/bin/bash

set -e

cd "$(dirname "$0")/.."

echo "=== MyFullstack indítása ==="

# .env létrehozása, ha még nincs
if [ -f ".env" ]; then
    echo ".env már létezik."
else
    cp .env.example .env
    echo ".env létrehozva."
fi

# Docker konténerek buildelése és indítása
echo "Docker konténerek indítása..."
docker compose up -d --build

# Frontend függőségek
echo "Frontend függőségek telepítése..."
docker compose exec frontend pnpm install

# Laravel Composer függőségek
echo "Laravel függőségek telepítése..."
docker compose exec php composer install

# Laravel APP_KEY
echo "Laravel APP_KEY ellenőrzése..."

if grep -q '^APP_KEY=.\+' .env; then
    echo "Az APP_KEY már létezik, nem változtatom meg."
else
    echo "APP_KEY nem található, generálása..."
    docker compose exec php php artisan key:generate
fi

# Adatbázis migráció
echo "Adatbázis migráció..."
docker compose exec php php artisan migrate --force

echo ""
echo "=== MyFullstack elindult ==="
echo ""
echo "Frontend:    http://localhost:5173"
echo "Frontend:    http://frontend.vm1.test"
echo "API:         http://api.vm1.test"
echo "Docs:        http://docs.vm1.test"
echo "phpMyAdmin:  http://pma.vm1.test"
echo "Mailcatcher: http://mailcatcher.vm1.test"