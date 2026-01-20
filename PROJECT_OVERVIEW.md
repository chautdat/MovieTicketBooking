# CGV Cinema – Tóm tắt nhanh

## Tổng quan
- Nền tảng đặt vé xem phim: chọn ghế realtime, thanh toán online, quản trị rạp/phim/lịch chiếu/combo.
- 3 dịch vụ tách biệt: API, web User, web Admin; đóng gói bằng Docker Compose.

## Stack chính
- Backend API: ASP.NET Core 8, EF Core + Pomelo MySQL, JWT, Swagger, SignalR/WebSocket giữ ghế, background cleanup, tích hợp ZaloPay/Twilio/Email.
- Database: MySQL 8; schema + dữ liệu mẫu `docker/cinema.sql`, bổ sung `docker/migrations/add_seat_reservation.sql`.
- Frontend User: Angular 16, PrimeNG/PrimeFlex, ngx-bootstrap, SignalR client, đa ngôn ngữ (ngx-translate), thanh toán VNPAY/ZaloPay.
- Frontend Admin: Angular 16 + PrimeNG cho CRUD quản lý phim/rạp/phòng/lịch chiếu/booking/tài khoản.
- Hạ tầng: Docker Compose (`db`, `api`, `admin`, `user`); Nginx cấu hình trong `docker/nginx-admin.conf` và `docker/nginx-user.conf`.

## Tính năng nổi bật
- Người dùng: duyệt phim, chọn suất, giữ ghế 5 phút (realtime màu ghế), đặt vé, thanh toán, QR vé, lịch sử vé, hồ sơ cá nhân.
- Quản trị: quản lý phim, rạp/phòng, suất chiếu, combo, booking, tài khoản, ngôn ngữ/subtitle.
- Realtime: Hub SignalR `/seatHub` + bảng `seat_reservation` chống trùng ghế.

## Chạy nhanh với Docker
```bash
cd /Users/chautandat/DoAn/book-ticket-cinema-main/book-ticket-cinema-main/book-ticket-cinema-main
docker-compose build
docker-compose up -d
docker exec -i book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema < docker/cinema.sql
docker exec book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema -e "CREATE TABLE IF NOT EXISTS seat_reservation (id int(11) NOT NULL AUTO_INCREMENT, seat_name varchar(20) NOT NULL, showtime_id int(11) NOT NULL, session_id varchar(100) NOT NULL, reserved_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP, expires_at datetime NOT NULL, PRIMARY KEY (id), UNIQUE KEY unique_seat_showtime (seat_name, showtime_id), KEY idx_showtime (showtime_id), KEY idx_session (session_id), KEY idx_expires (expires_at)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;"
```
- Truy cập: User `http://localhost:4200`, Admin `http://localhost:4201`, Swagger `http://localhost:5113/swagger`.
- Tài khoản mẫu: Admin `admin@gmail.com` / `admin`; User `chautdat2024@gmail.com` / `Tandat1109@`.

## Cấu trúc nhanh
- `cinema/cinema/cinema`: API .NET 8 (Controllers, Models, Services, Helpers, SignalR Hub).
- `cinema_user/cinema_user`: Web người dùng (Angular 16).
- `cinema_admin`: Web quản trị (Angular 16).
- `docker`: SQL, migration, nginx config; `docker-compose.yml`, Dockerfile API/Admin/User.
- `scripts/import-movies.js`: Script Node (mysql2) nhập dữ liệu phim.

## Gợi ý trình bày
- Nhấn mạnh trải nghiệm giữ ghế realtime + thanh toán kép (ZaloPay, VNPAY).
- Giải thích kiến trúc tách dịch vụ, triển khai nhanh bằng Docker Compose.
- Demo luồng: chọn phim → suất → giữ ghế → thanh toán → nhận QR vé. 
