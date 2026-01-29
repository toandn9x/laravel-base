# Lead Management System

## 1. Cài đặt

### Windows
Cài Docker Desktop

### Linux

🔹 BƯỚC 1: Cài Docker (1 lần duy nhất)

```bash
sudo yum update -y
curl -fsSL https://get.docker.com | sudo sh
sudo systemctl enable docker
sudo systemctl start docker
```

Kiểm tra:

```bash
docker --version
```

### Chạy Docker
🔥 BƯỚC 1: Start Docker service

```bash
sudo systemctl start docker
```

🔥 BƯỚC 2: Cho Docker tự chạy khi reboot

```bash
sudo systemctl enable docker
```

🔥 BƯỚC 3: Kiểm tra Docker đã chạy chưa

```bash
systemctl status docker
```

Phải thấy: `Active: active (running)`

### Clone Project

```bash
docker compose exec app cp .env.example .env
docker compose exec app composer install
docker compose exec app php artisan key:generate
docker compose exec app php artisan migrate
docker compose up -d
```

## 2. Các lệnh DEV thường dùng

### Artisan

```bash
docker compose exec app php artisan migrate
docker compose exec app php artisan make:model Post -m
docker compose exec app php artisan tinker
```

### Composer

```bash
docker compose exec app composer install
docker compose exec app composer require spatie/laravel-permission
```

## 3. Database

- **Host:** mariadb
- **Port:** 3306
- **DB:** laravel
- **User:** laravel
- **Pass:** laravel

## 4. Dừng / Chạy lại

```bash
docker compose down
docker compose up -d
```

## 5. Xử lý lỗi

### Fix phân quyền

```bash
docker compose exec app chown -R www-data:www-data storage bootstrap/cache
docker compose exec app chmod -R 775 storage bootstrap/cache
```

### Fix: SQLSTATE[42S02]: Base table or view not found: 1146 Table 'laravel.sessions' doesn't exist

```bash
docker compose exec app php artisan migrate
```
