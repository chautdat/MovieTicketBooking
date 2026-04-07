# 🎬 CGV Cinema - Movie Ticket Booking System

<p align="center">
  <img src="cinema_user/cinema_user/src/assets/css/assetsCinema/images/logo.png" alt="CGV Cinema Logo" width="120"/>
</p>

<p align="center">
  <strong>A full-stack movie ticket booking platform with realtime seat reservation, online payment, and admin management</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/.NET%208-512BD4?style=flat&logo=dotnet&logoColor=white" alt=".NET 8"/>
  <img src="https://img.shields.io/badge/Angular%2016-DD0031?style=flat&logo=angular&logoColor=white" alt="Angular 16"/>
  <img src="https://img.shields.io/badge/MySQL%208-4479A1?style=flat&logo=mysql&logoColor=white" alt="MySQL 8"/>
  <img src="https://img.shields.io/badge/SignalR-Realtime-5E5E5E?style=flat" alt="SignalR"/>
  <img src="https://img.shields.io/badge/Docker-Ready-2496ED?style=flat&logo=docker&logoColor=white" alt="Docker"/>
  <img src="https://img.shields.io/badge/Swagger-API-85EA2D?style=flat&logo=swagger&logoColor=black" alt="Swagger"/>
</p>

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [System Architecture](#system-architecture)
- [Quick Start](#quick-start)
- [API Endpoints](#api-endpoints)
- [Database Schema](#database-schema)
- [Realtime Seat Reservation](#realtime-seat-reservation)
- [Booking and Payment Flow](#booking-and-payment-flow)
- [Deployment](#deployment)
- [Security](#security)
- [Testing](#testing)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [License](#license)

---

## Overview

CGV Cinema is a movie ticket booking system built around three deployable apps:

- `cinema/cinema/cinema`: ASP.NET Core 8 backend API
- `cinema_user/cinema_user`: Angular 16 customer web app
- `cinema_admin`: Angular 16 admin dashboard

The platform lets customers browse movies, select showtimes, reserve seats in realtime, pay with cash or ZaloPay, and receive QR-based tickets. Administrators manage movies, cinemas, rooms, seats, showtimes, combos, bookings, payments, ratings, accounts, and live chat.

### Key Highlights

| Feature | Description |
| --- | --- |
| Realtime seat lock | SignalR keeps seat state synced across browsers and expires holds automatically. |
| Online payment | Cash checkout and ZaloPay sandbox flow are supported. |
| QR ticketing | Every successful booking generates a ticket number and QR code. |
| Admin operations | CRUD for catalog, bookings, accounts, ratings, and content. |
| Multilingual UI | The user app supports Vietnamese and English through ngx-translate. |
| Customer engagement | Chat, follow, rating, profile, and password recovery flows are included. |

---

## Features

### Customer Features

| Category | Features |
| --- | --- |
| Browse and discover | Home page, movie details, trailers, cinema list, gallery, news, feedback, food-drink, shopping, and entertainment pages. |
| Booking flow | Choose a movie, select a cinema and showtime, reserve seats in realtime, and add combos. |
| Account management | Register, log in, Google login, verify account, recover password, and manage profile data. |
| Tickets and payments | Cash and ZaloPay checkout, payment return page, thank-you page, ticket history, QR ticket, email/SMS receipts. |
| Social actions | Follow movies, rate movies, and chat with support/admin. |
| Accessibility | Vietnamese/English language switching and a responsive Angular UI. |

### Admin Features

| Category | Features |
| --- | --- |
| Dashboard | Overview screens for bookings, ratings, and operational activity. |
| Catalog management | Create and update movies, cinemas, rooms, seats, showtimes, subtitles, and combos. |
| Operations | Review bookings, payments, accounts, chat, ratings, and seat availability. |
| Content control | Upload movie posters, update trailers, and soft-disable records through status flags. |
| Access control | Protected admin routes and an access-denied page for unauthorized users. |

---

## Tech Stack

### Backend

| Technology | Purpose |
| --- | --- |
| ASP.NET Core 8 | REST API and server-side application host |
| Entity Framework Core + Pomelo MySQL | Database access and ORM |
| JWT | Authentication and authorization |
| SignalR | Realtime seat reservation updates |
| WebSocket endpoint | Lightweight broadcast channel at `/ws` |
| Swagger | API documentation |
| BCrypt.Net | Password hashing |
| Google.Apis.Auth | Google sign-in validation |
| Twilio | SMS support |
| Newtonsoft.Json | JSON serialization helpers |

### Frontend - User App

| Technology | Purpose |
| --- | --- |
| Angular 16 | Customer-facing web app |
| PrimeNG | UI components |
| ngx-translate | Vietnamese/English translation |
| @microsoft/signalr | Realtime seat reservation client |
| angularx-qrcode | QR ticket rendering |
| ngx-bootstrap | Date picker and UI helpers |
| RxJS | Reactive state and async flows |

### Frontend - Admin App

| Technology | Purpose |
| --- | --- |
| Angular 16 | Admin dashboard |
| PrimeNG | Admin UI components |
| Route guards | Login protection and access control |

### DevOps and Tooling

| Technology | Purpose |
| --- | --- |
| Docker and Docker Compose | Local multi-service deployment |
| Nginx | Static hosting for Angular apps |
| SQL seed files | Database bootstrap and demo data |
| `scripts/import-movies.js` | Optional movie import utility backed by `mysql2` |

---

## System Architecture

```text
┌──────────────────────┐      ┌──────────────────────┐
│ Angular User App     │      │ Angular Admin App    │
│ localhost:4200       │      │ localhost:4201       │
└──────────┬───────────┘      └──────────┬───────────┘
           │ HTTP / SignalR               │
           └──────────────┬───────────────┘
                          ▼
┌───────────────────────────────────────────────────────────┐
│ ASP.NET Core 8 API                                         │
│ - REST endpoints                                           │
│ - JWT authentication                                       │
│ - SignalR hub at /seatHub                                 │
│ - Raw WebSocket endpoint at /ws                            │
│ - ZaloPay create/callback flow                              │
│ - Expired reservation cleanup service                       │
└───────────────┬──────────────────────┬────────────────────┘
                │                      │
                ▼                      ▼
        ┌──────────────┐       ┌────────────────────┐
        │ MySQL 8      │       │ Email / SMS / QR   │
        │ cinema DB    │       │ notifications      │
        └──────────────┘       └────────────────────┘
```

---

## Quick Start

### Prerequisites

- Docker Desktop
- 4 GB RAM or more
- Ports `4200`, `4201`, `5113`, and `3307`

### Option 1: Docker Setup (Recommended)

```bash
git clone <your-repo-url>
cd MovieTicketBooking
docker-compose up -d --build
```

The first run initializes MySQL from `docker/init.sql`.

If you need a clean reset:

```bash
docker-compose down -v
docker-compose up -d --build
```

If you want the larger legacy dataset, import `docker/cinema.sql` after the containers start.

### Option 2: Manual Development

```bash
# Backend API
cd cinema/cinema/cinema
dotnet restore
dotnet run

# User app
cd cinema_user/cinema_user
npm install
npm start

# Admin app
cd cinema_admin
npm install
npm start
```

The Angular apps expect the API at `http://localhost:5113/api/`. If you change the backend port, update the base URL services in both Angular projects.

### Access URLs

| Service | URL | Notes |
| --- | --- | --- |
| User app | http://localhost:4200 | Customer-facing booking site |
| Admin app | http://localhost:4201 | Administration dashboard |
| API | http://localhost:5113 | ASP.NET Core backend |
| Swagger | http://localhost:5113/swagger | API documentation |
| MySQL | localhost:3307 | Docker host port for the database |

### Default Login

- Admin: `admin@gmail.com` / `Admin@123`
- The clean Docker seed includes admin data and demo catalog records.
- Additional legacy sample data is available in `docker/cinema.sql`.

---

## API Endpoints

Swagger exposes the full contract, but these are the main groups used by the apps.

### Authentication and Accounts

| Method | Endpoints |
| --- | --- |
| `POST` | `/api/account/login`, `/api/account/register`, `/api/account/verify`, `/api/account/sendMail`, `/api/google/google-login`, `/api/google/google-register` |
| `GET` | `/api/account/findAll`, `/api/account/findById/{id}`, `/api/account/findByEmail/{email}`, `/api/account/verify` |
| `PUT` | `/api/account/update` |
| `DELETE` | `/api/account/delete/{id}` |

### Movies and Catalog

| Method | Endpoints |
| --- | --- |
| `GET` | `/api/movie/findAll`, `/api/movie/findAllByStatus`, `/api/movie/findMovieById/{id}`, `/api/movie/findMovie` |
| `POST` | `/api/movie/create` |
| `PUT` | `/api/movie/edit` |
| `DELETE` | `/api/movie/delete/{id}` |

| Method | Endpoints |
| --- | --- |
| `GET` | `/api/cinema/findAll`, `/api/room/findAll`, `/api/room/findByCinemaId/{id}`, `/api/seat/findAll`, `/api/combo/findAll`, `/api/sub/findAll` |
| `POST` | `/api/cinema/create`, `/api/room/create`, `/api/seat/create`, `/api/combo/create`, `/api/sub/create` |
| `PUT` | `/api/cinema/update`, `/api/room/edit`, `/api/seat/edit`, `/api/combo/edit` |
| `DELETE` | `/api/cinema/delete/{id}`, `/api/room/delete/{id}`, `/api/seat/delete/{id}`, `/api/combo/delete/{id}`, `/api/sub/delete/{id}` |

### Showtimes and Booking

| Method | Endpoints |
| --- | --- |
| `GET` | `/api/showTime/findAll`, `/api/showTime/findAllByCinema/{cinemaId}`, `/api/showTime/findById/{id}`, `/api/showTime/findMovie`, `/api/showTime/checkSeat/{bookingId}` |
| `POST` | `/api/showTime/create`, `/api/booking/create`, `/api/booking/createBookingDetails` |
| `PUT` | `/api/showTime/edit` |
| `DELETE` | `/api/showTime/delete/{id}`, `/api/booking/delete/{bookingId}` |

### Realtime Seat Reservation

| Method | Endpoints |
| --- | --- |
| `GET` | `/api/SeatReservation/status/{showtimeId}?sessionId=...` |
| `POST` | `/api/SeatReservation/reserve`, `/api/SeatReservation/release`, `/api/SeatReservation/release-all`, `/api/SeatReservation/confirm/{showtimeId}?sessionId=...` |

### Payments

| Method | Endpoints |
| --- | --- |
| `GET` | `/api/payment/findAll`, `/api/payment/history?email=...`, `/api/payment/findById/{id}`, `/api/payment/by-transaction/{transNo}`, `/api/payment/sendSMS?body=...` |
| `POST` | `/api/payment/create`, `/api/payment/sendMail`, `/api/payment/zalopay/create`, `/api/payment/zalopay/callback` |
| `DELETE` | `/api/payment/delete/{id}` |

### Social and Community

| Method | Endpoints |
| --- | --- |
| `GET` | `/api/chat/findChatByAccountId/{accountId}`, `/api/chat/listUser`, `/api/rating/findAll/{movieId}`, `/api/rating/findAllByMovie/{movieId}`, `/api/rating/average/{movieId}`, `/api/follow/findAll`, `/api/follow/findById/{id}` |
| `POST` | `/api/chat/newChat`, `/api/rating/create`, `/api/follow/create` |

---

## Database Schema

### Core Tables

| Area | Tables |
| --- | --- |
| Identity | `account` |
| Catalog | `cinema`, `room`, `seat`, `movie`, `language`, `movie_language`, `sub` |
| Booking | `showtime`, `booking`, `booking_details`, `combo`, `combo_details`, `payment` |
| Realtime | `seat_reservation` |
| Community | `rating`, `follow`, `chat` |

### Important Notes

- `seatType`: `0 = Standard`, `1 = VIP`, `2 = Sweetbox`
- `paymentType`: `0 = Cash`, `1 = ZaloPay`
- `seat_reservation` keeps seat holds per `showtime_id` and `session_id`
- Reservations expire after 5 minutes

### Seat Reservation Table

```sql
CREATE TABLE seat_reservation (
  id INT AUTO_INCREMENT PRIMARY KEY,
  seat_name VARCHAR(20) NOT NULL,
  showtime_id INT NOT NULL,
  session_id VARCHAR(100) NOT NULL,
  reserved_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  expires_at DATETIME NOT NULL,
  UNIQUE KEY unique_seat_showtime (seat_name, showtime_id)
);
```

---

## Realtime Seat Reservation

The seat reservation system is one of the core parts of the project.

- Each browser tab receives a unique `sessionId` in `sessionStorage`
- The client joins a SignalR group named `showtime_{id}`
- `SeatHub` broadcasts `SeatReserved` and `SeatReleased` events
- `GET /api/SeatReservation/status/{showtimeId}` returns booked and reserved seats
- The same session can renew its own hold
- Holds expire after 5 minutes
- `SeatReservationCleanupService` clears expired holds every 30 seconds
- `POST /api/SeatReservation/confirm/{showtimeId}` releases seats after a successful checkout

Typical flow:

1. Open a showtime page.
2. Connect to `/seatHub` and join the showtime group.
3. Reserve seats.
4. Checkout with cash or ZaloPay.
5. Confirm booking and release the temporary hold.

---

## Booking and Payment Flow

1. Customer selects a movie, cinema, and showtime.
2. The app fetches current seat status and joins realtime updates.
3. Seats are reserved for 5 minutes while the customer finishes checkout.
4. The user chooses `cash` or `ZaloPay`.
5. Cash checkout creates the booking and payment record immediately.
6. ZaloPay checkout calls `/api/payment/zalopay/create`, then finalizes through `/api/payment/zalopay/callback`.
7. Successful orders generate a ticket number, QR code, ticket details page, and thank-you page.
8. Email and SMS receipts can be triggered from the payment flow.

---

## Deployment

### Docker Services

| Service | Port(s) | Description |
| --- | --- | --- |
| `db` | `3307:3306` | MySQL 8 database |
| `api` | `5113` | ASP.NET Core 8 backend |
| `user` | `4200` | Angular customer app |
| `admin` | `4201` | Angular admin app |

### Environment Variables

| Variable | Purpose |
| --- | --- |
| `ConnectionStrings__DefaultConnection` | MySQL connection string |
| `Jwt__Key` | JWT signing secret |
| `Jwt__Issuer` | Token issuer |
| `Jwt__Audience` | Token audience |
| `Payment:ZaloPay` | ZaloPay sandbox credentials in appsettings |

### Notes

- The database seed comes from `docker/init.sql` on first run.
- `Dockerfile.api`, `Dockerfile.user`, and `Dockerfile.admin` build the three services.
- Nginx serves the Angular apps in the frontend containers.
- Replace placeholder secrets before using the project outside local development.

---

## Security

- JWT authentication for backend access
- BCrypt password hashing
- CORS configuration on the API
- Input validation on create and edit endpoints
- Route guards for the admin area
- Seat ownership checks tied to session IDs
- Automatic cleanup for expired seat reservations
- Soft delete patterns through status flags

---

## Testing

There is no dedicated backend test project committed in this repository right now, so the fastest verification path is smoke testing.

### Recommended Smoke Tests

1. Open `http://localhost:5113/swagger` and verify the API starts correctly.
2. Open the user app and admin app in separate browser windows.
3. Open the same showtime in two tabs and confirm seat state syncs in realtime.
4. Complete a checkout and confirm the QR ticket appears on the thank-you and ticket detail pages.

### Angular Tests

If you add or extend specs, use the standard Angular test command in each frontend:

```bash
npm test
```

---

## Project Structure

```text
MovieTicketBooking/
├── cinema/
│   └── cinema/
│       └── cinema/
│           ├── Controllers/
│           ├── Helpers/
│           ├── Models/
│           ├── Services/
│           └── wwwroot/
├── cinema_user/
│   └── cinema_user/
│       └── src/
├── cinema_admin/
│   └── src/
├── docker/
│   ├── init.sql
│   ├── cinema.sql
│   ├── migrations/
│   ├── nginx-user.conf
│   └── nginx-admin.conf
├── scripts/
│   └── import-movies.js
├── docker-compose.yml
├── Dockerfile.api
├── Dockerfile.user
├── Dockerfile.admin
├── PROJECT_OVERVIEW.md
├── QUICKSTART.md
├── QUICKRUN.md
└── README.md
```

---

## Contributing

1. Fork the repository.
2. Create a feature branch.
3. Commit your changes.
4. Push the branch to your fork.
5. Open a pull request.

---

## License

This project is developed for educational purposes as part of a university capstone project.
