#!/bin/bash

set -e

cd "$(dirname "$0")/.."

echo "=== Laravel major verzió ellenőrzése ==="

echo ""
echo "Jelenlegi Laravel verzió:"
docker compose exec php php artisan --version

echo ""
echo "Elavult Composer csomagok:"
docker compose exec php composer outdated || true

echo ""
echo "Laravel következő major verzió kompatibilitás:"
docker compose exec php composer why-not laravel/framework ^13.0 || true

echo ""
echo "=== Ellenőrzés kész ==="