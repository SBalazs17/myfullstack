#!/bin/bash

set -e

cd "$(dirname "$0")/.."

echo "MyFullstack leállítása..."

docker compose down

echo "MyFullstack leállítva."