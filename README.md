# 🎬 CGV Cinema - Hệ Thống Đặt Vé Xem Phim

## 📋 Mô Tả Dự Án

Hệ thống đặt vé xem phim trực tuyến với các tính năng:

- Xem danh sách phim đang chiếu
- Đặt vé xem phim online
- Chọn ghế realtime (ghế đang được người khác chọn sẽ hiển thị khác màu)
- Thanh toán qua ZaloPay hoặc tiền mặt
- Quản lý rạp, phòng chiếu, suất chiếu (Admin)

## 🛠️ Công Nghệ Sử Dụng

| Thành phần         | Công nghệ                          |
| ------------------ | ---------------------------------- |
| **Backend API**    | .NET Core 8, Entity Framework Core |
| **Frontend User**  | Angular 15+                        |
| **Frontend Admin** | Angular 15+                        |
| **Database**       | MySQL 8.0                          |
| **Realtime**       | SignalR                            |
| **Container**      | Docker, Docker Compose             |

## 📁 Cấu Trúc Thư Mục

```
book-ticket-cinema/
├── cinema/                    # Backend API (.NET Core)
│   └── cinema/
│       └── cinema/
│           ├── Controllers/   # API Controllers
│           ├── Models/        # Database Models
│           ├── Services/      # Business Logic
│           └── Helpers/       # Utilities (SignalR Hub, etc.)
├── cinema_admin/              # Frontend Admin (Angular)
│   └── src/
│       └── app/
├── cinema_user/               # Frontend User (Angular)
│   └── cinema_user/
│       └── src/
│           └── app/
├── docker/                    # Docker config files
│   ├── cinema.sql            # Database schema & data
│   └── migrations/           # SQL migrations
├── docker-compose.yml        # Docker Compose config
├── Dockerfile.api            # Dockerfile cho API
├── Dockerfile.admin          # Dockerfile cho Admin
└── Dockerfile.user           # Dockerfile cho User
```

---

## 🐳 CÁCH CHẠY VỚI DOCKER (Khuyến nghị)

### Yêu Cầu

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) đã được cài đặt

### Bước 1: Clone project

```bash
git clone <repository-url>
cd book-ticket-cinema-main
```

### Bước 2: Build và chạy tất cả services

```bash
# Build tất cả containers
docker-compose build

# Khởi động tất cả services
docker-compose up -d
```

### Bước 3: Import database (chỉ cần làm lần đầu)

```bash
# Đợi MySQL khởi động xong (khoảng 10-15 giây)
# Sau đó import schema và dữ liệu
docker exec -i book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema < docker/cinema.sql

# Tạo bảng seat_reservation cho tính năng giữ ghế realtime
docker exec book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema -e "
CREATE TABLE IF NOT EXISTS seat_reservation (
  id int(11) NOT NULL AUTO_INCREMENT,
  seat_name varchar(20) NOT NULL,
  showtime_id int(11) NOT NULL,
  session_id varchar(100) NOT NULL,
  reserved_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at datetime NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY unique_seat_showtime (seat_name, showtime_id),
  KEY idx_showtime (showtime_id),
  KEY idx_session (session_id),
  KEY idx_expires (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
"
```

### Bước 4: Truy cập ứng dụng

| Service           | URL                           | Mô tả                       |
| ----------------- | ----------------------------- | --------------------------- |
| **User Website**  | http://localhost:4200         | Trang đặt vé cho khách hàng |
| **Admin Website** | http://localhost:4201         | Trang quản trị              |
| **API Swagger**   | http://localhost:5113/swagger | API Documentation           |

### Tài khoản đăng nhập mặc định

**Admin:**

- Email: `admin@gmail.com`
- Password: `admin`

**User:**

- Email: `chautdat2024@gmail.com`
- Password: `Tandat1109@`

---

## 🔧 CÁC LỆNH DOCKER THƯỜNG DÙNG

### Khởi động / Dừng services

```bash
# Khởi động tất cả
docker-compose up -d

# Dừng tất cả
docker-compose down

# Restart một service cụ thể
docker-compose restart api
docker-compose restart user
docker-compose restart admin
docker-compose restart db
```

### Build lại khi có thay đổi code

```bash
# Build lại tất cả
docker-compose build

# Build lại một service cụ thể
docker-compose build api
docker-compose build user
docker-compose build admin

# Build và chạy luôn
docker-compose up -d --build
```

### Xem logs

```bash
# Xem logs tất cả services
docker-compose logs -f

# Xem logs một service cụ thể
docker-compose logs -f api
docker-compose logs -f user
docker-compose logs -f db

# Xem 50 dòng logs cuối
docker logs book-ticket-cinema-main-api-1 --tail 50
```

### Kiểm tra trạng thái

```bash
# Xem các containers đang chạy
docker-compose ps

# Xem chi tiết một container
docker inspect book-ticket-cinema-main-api-1
```

### Truy cập MySQL

```bash
# Vào MySQL shell
docker exec -it book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema

# Chạy một câu SQL
docker exec book-ticket-cinema-main-db-1 mysql -u root -pcinema123 -e "SHOW TABLES FROM cinema;"
```

### Xóa và tạo lại từ đầu

```bash
# Dừng và xóa containers + volumes (MẤT HẾT DỮ LIỆU)
docker-compose down -v

# Build và chạy lại
docker-compose up -d --build

# Import lại database
docker exec -i book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema < docker/cinema.sql
```

---

## 💻 CÁCH CHẠY KHÔNG DÙNG DOCKER (Development)

### Yêu Cầu

- [.NET SDK 8.0](https://dotnet.microsoft.com/download/dotnet/8.0)
- [Node.js 18+](https://nodejs.org/)
- [MySQL 8.0](https://dev.mysql.com/downloads/mysql/)
- [Angular CLI](https://angular.io/cli): `npm install -g @angular/cli`

### 1. Cài đặt Database

```bash
# Tạo database
mysql -u root -p -e "CREATE DATABASE cinema;"

# Import schema và dữ liệu
mysql -u root -p cinema < docker/cinema.sql
```

### 2. Chạy Backend API

```bash
cd cinema/cinema/cinema

# Cập nhật connection string trong appsettings.json nếu cần
# "DefaultConnection": "Server=localhost;Port=3306;Database=cinema;User=root;Password=YOUR_PASSWORD;"

# Restore packages
dotnet restore

# Chạy API
dotnet run

# API sẽ chạy tại: http://localhost:5113
```

### 3. Chạy Frontend User

```bash
cd cinema_user/cinema_user

# Cài đặt dependencies
npm install

# Chạy development server
npm start
# hoặc
ng serve

# Website sẽ chạy tại: http://localhost:4200
```

### 4. Chạy Frontend Admin

```bash
cd cinema_admin

# Cài đặt dependencies
npm install

# Chạy development server
npm start
# hoặc
ng serve --port 4201

# Website sẽ chạy tại: http://localhost:4201
```

---

## 🔌 API Endpoints Chính

### Authentication

| Method | Endpoint                | Mô tả     |
| ------ | ----------------------- | --------- |
| POST   | `/api/account/login`    | Đăng nhập |
| POST   | `/api/account/register` | Đăng ký   |

### Movies

| Method | Endpoint          | Mô tả              |
| ------ | ----------------- | ------------------ |
| GET    | `/api/movie`      | Lấy danh sách phim |
| GET    | `/api/movie/{id}` | Chi tiết phim      |

### Showtimes

| Method | Endpoint             | Mô tả                    |
| ------ | -------------------- | ------------------------ |
| GET    | `/api/showtime`      | Lấy danh sách suất chiếu |
| GET    | `/api/showtime/{id}` | Chi tiết suất chiếu      |

### Booking

| Method | Endpoint            | Mô tả            |
| ------ | ------------------- | ---------------- |
| POST   | `/api/booking`      | Tạo booking      |
| GET    | `/api/booking/{id}` | Chi tiết booking |

### Seat Reservation (Realtime)

| Method | Endpoint                                   | Mô tả                |
| ------ | ------------------------------------------ | -------------------- |
| GET    | `/api/SeatReservation/status/{showtimeId}` | Lấy trạng thái ghế   |
| POST   | `/api/SeatReservation/reserve`             | Giữ chỗ ghế (5 phút) |
| POST   | `/api/SeatReservation/release`             | Hủy giữ chỗ          |

### SignalR Hub

- **URL:** `ws://localhost:5113/seatHub`
- **Events:** `SeatReserved`, `SeatReleased`

---

## ⚠️ Xử Lý Lỗi Thường Gặp

### 1. Lỗi "Table doesn't exist"

```bash
# Import lại database
docker exec -i book-ticket-cinema-main-db-1 mysql -u root -pcinema123 cinema < docker/cinema.sql
```

### 2. Lỗi "Connection refused" khi gọi API

```bash
# Kiểm tra API có đang chạy không
docker-compose ps

# Restart API
docker-compose restart api
```

### 3. Lỗi npm ci khi build Docker

```bash
# Cập nhật package-lock.json
cd cinema_user/cinema_user
npm install --package-lock-only

# Build lại
docker-compose build user --no-cache
```

### 4. Lỗi port đã được sử dụng

```bash
# Kiểm tra process đang dùng port
lsof -i :4200
lsof -i :5113

# Kill process
kill -9 <PID>
```

---

## 📞 Liên Hệ

- **Email:** chautdat1109@gmail.com
- **GitHub:** [Repository URL]

---

## 📄 License

MIT License - Xem file [LICENSE](LICENSE) để biết thêm chi tiết.
