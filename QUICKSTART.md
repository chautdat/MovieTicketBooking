# 🚀 Quick Start - CGV Cinema

## Chạy nhanh với Docker

```bash
# 1. Build và chạy
docker-compose up -d --build

# 2. Đợi 10s rồi import database
docker exec -i book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema < docker/cinema.sql

# 3. Tạo bảng seat_reservation
docker exec book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema -e "
CREATE TABLE IF NOT EXISTS seat_reservation (
  id int(11) NOT NULL AUTO_INCREMENT,
  seat_name varchar(20) NOT NULL,
  showtime_id int(11) NOT NULL,
  session_id varchar(100) NOT NULL,
  reserved_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at datetime NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY unique_seat_showtime (seat_name, showtime_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
"

# 4. Restart API
docker-compose restart api
```

## Truy cập

| Trang       | URL                           |
| ----------- | ----------------------------- |
| 🎬 User     | http://localhost:4200         |
| 🔧 Admin    | http://localhost:4201         |
| 📚 API Docs | http://localhost:5113/swagger |

## Đăng nhập

- **Admin:** `admin@gmail.com` / `admin`
- **User:** `acc1@gmail.com` / `123456`

## Lệnh thường dùng

```bash
docker-compose up -d          # Khởi động
docker-compose down           # Dừng
docker-compose logs -f api    # Xem logs API
docker-compose restart api    # Restart API
```

## Gặp lỗi?

```bash
# Reset toàn bộ
docker-compose down -v
docker-compose up -d --build
# Rồi import lại database như bước 2, 3, 4
```
