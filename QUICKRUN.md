# Quick Run (Docker Only)

Yêu cầu: đã cài Docker Desktop.

```bash
# 1) Vào thư mục dự án
cd /Users/chautandat/DoAn/book-ticket-cinema-main/book-ticket-cinema-main/book-ticket-cinema-main

# 2) Build và khởi động tất cả services
docker-compose build
docker-compose up -d

# 3) Import database (làm 1 lần sau khi db lên ~10-15s)
docker exec -i book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema < docker/cinema.sql
docker exec book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema -e "CREATE TABLE IF NOT EXISTS seat_reservation (id int(11) NOT NULL AUTO_INCREMENT, seat_name varchar(20) NOT NULL, showtime_id int(11) NOT NULL, session_id varchar(100) NOT NULL, reserved_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP, expires_at datetime NOT NULL, PRIMARY KEY (id), UNIQUE KEY unique_seat_showtime (seat_name, showtime_id), KEY idx_showtime (showtime_id), KEY idx_session (session_id), KEY idx_expires (expires_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;"
```

Truy cập:
- User: http://localhost:4200
- Admin: http://localhost:4201
- API Swagger: http://localhost:5113/swagger

Lệnh hữu ích:
- Trạng thái: `docker-compose ps`
- Logs: `docker-compose logs -f` hoặc `docker logs book-ticket-cinema-main-api-1 --tail 50`
- Dừng: `docker-compose down`
- Reset sạch (mất dữ liệu): `docker-compose down -v` rồi chạy lại bước 2 và 3
