#!/bin/bash
set -e

echo "🚀 Setup Laravel (PHP 8.3 + MariaDB)"

docker compose build

mkdir -p src

if [ ! -f "src/artisan" ]; then
  echo "📦 Creating Laravel project..."
  MSYS_NO_PATHCONV=1 docker compose run --rm \
    app \
    composer create-project laravel/laravel .
fi

docker compose up -d

sleep 10

docker compose exec app php artisan key:generate
docker compose exec app php artisan migrate

echo "✅ DONE → http://localhost:8000"
