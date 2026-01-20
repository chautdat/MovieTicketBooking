using System;
using System.Linq;                        // Cho LINQ như Where, Select, Any
using System.Globalization;              // Cho DateTime.ParseExact
using cinema.Models;                      // Import model Showtime và MyDbContext

namespace cinema.Services
{
    /// <summary>
    /// Triển khai nghiệp vụ cho ShowTimeService: CRUD, truy vấn và kiểm tra ghế
    /// </summary>
    public class ShowTimeServiceImpl : ShowTimeService
    {
        private readonly MyDbContext db; // DbContext chứa DbSet<Showtimes>

        /// <summary>
        /// Constructor: Dependency Injection nhận MyDbContext từ container
        /// </summary>
        public ShowTimeServiceImpl(MyDbContext _db)
        {
            db = _db;
        }

        /// <summary>
        /// Kiểm tra danh sách ghế đã đặt cho một suất chiếu
        /// </summary>
        /// <param name="id">Mã showtime</param>
        /// <returns>dynamic bao gồm danh sách BookingDetails (SeatId, SeatName)</returns>
        public dynamic checkSeat(int id)
        {
            return db.Showtimes
                .Where(s => s.Id == id)
                .Select(s => new
                {
                    Bookings = s.Bookings.Select(b => new  // Với mỗi booking
                    {
                        BookingDetails = b.BookingDetails
                            .Select(d => new
                            {
                                SeatId = d.SeatId,      // Mã ghế
                                SeatName = d.Seat.Name   // Tên ghế
                            }).ToList()
                    })
                })
                .FirstOrDefault(); // Lấy showtime đầu tiên hoặc null
        }

        /// <summary>
        /// Lấy chi tiết một showtime theo Id, bao gồm thông tin phim, rạp, phòng, subscription
        /// </summary>
        public dynamic findById(int id)
        {
            return db.Showtimes
                .Where(s => s.Id == id)
                .Select(s => new
                {
                    Id = s.Id,
                    Title = s.Movie.Title,                // Tiêu đề phim
                    MovieId = s.MovieId,
                    Description = s.Movie.Description,
                    Duration = s.Movie.Duration,
                    Genre = s.Movie.Genre,
                    ReleaseDate = s.Movie.ReleaseDate,
                    Age = s.Movie.Age,
                    Trailer = s.Movie.Trailer,
                    Director = s.Movie.Director,
                    Actor = s.Movie.Actor,
                    Publisher = s.Movie.Publisher,
                    Photo = s.Movie.Photo,
                    CinemaId = s.CinemaId,
                    CinemaName = s.Cinema.Name,           // Tên rạp
                    RoomId = s.RoomId,
                    ShowDate = s.ShowDate,                // Ngày-giờ đầy đủ
                    ShowTime = s.ShowDate.ToString("HH:mm"), // Chỉ giờ:phút
                    SubId = s.SubId,
                    SubName = s.Sub.Name,                 // Tên gói
                    Status = s.Status
                })
                .FirstOrDefault(); // Lấy một record hoặc null
        }

        /// <summary>
        /// Lấy đối tượng Showtime nguyên thể (để update)
        /// </summary>
        public Showtime findById1(int id)
        {
            return db.Showtimes.FirstOrDefault(s => s.Id == id);
        }

        /// <summary>
        /// Lấy danh sách tất cả showtimes active
        /// </summary>
        public dynamic findAll()
        {
            return db.Showtimes
                .Where(s => s.Status == true)         // Chỉ showtime active
                .Select(s => new
                {
                    Id = s.Id,
                    Title = s.Movie.Title,
                    Description = s.Movie.Description,
                    Duration = s.Movie.Duration,
                    Genre = s.Movie.Genre,
                    ReleaseDate = s.Movie.ReleaseDate,
                    Age = s.Movie.Age,
                    Trailer = s.Movie.Trailer,
                    Director = s.Movie.Director,
                    Actor = s.Movie.Actor,
                    Publisher = s.Movie.Publisher,
                    Photo = s.Movie.Photo,
                    CinemaName = s.Cinema.Name,
                    ShowDate = s.ShowDate,
                    ShowTime = s.ShowDate.ToString("HH:mm"),
                    SubId = s.SubId,
                    roomId = s.RoomId,
                    RoomName = s.Room.Name,
                    SubName = s.Sub.Name,
                    Status = s.Status
                })
                .ToList(); // Thực thi và trả về List
        }

        /// <summary>
        /// Lấy danh sách showtimes theo ngày, rạp và phim cụ thể
        /// </summary>
        public dynamic findMovie(bool status, string date, int cinemaId, int movieId)
        {
            // Parse ngày đầu vào dd/MM/yyyy
            var date1 = DateTime.ParseExact(date, "dd/MM/yyyy", CultureInfo.InvariantCulture);
            Console.WriteLine(date1); // Log ngày parse

            return db.Showtimes
                .Where(s => s.Status == status
                            && s.ShowDate.Date == date1.Date
                            && s.CinemaId == cinemaId
                            && s.MovieId == movieId)    // Điều kiện lọc
                .Select(s => new
                {
                    Id = s.Id,
                    Title = s.Movie.Title,
                    Description = s.Movie.Description,
                    Duration = s.Movie.Duration,
                    Genre = s.Movie.Genre,
                    ReleaseDate = s.Movie.ReleaseDate,
                    Age = s.Movie.Age,
                    Trailer = s.Movie.Trailer,
                    Director = s.Movie.Director,
                    Actor = s.Movie.Actor,
                    Publisher = s.Movie.Publisher,
                    Photo = s.Movie.Photo,
                    CinemaId = s.Cinema.Id,
                    CinemaName = s.Cinema.Name,
                    ShowDate = s.ShowDate,
                    ShowTime = s.ShowDate.ToString("HH:mm"),
                    SubId = s.SubId,
                    RoomId = s.RoomId,
                    RoomName = s.Room.Name,
                    SubName = s.Sub.Name
                })
                .ToList(); // Chuyển kết quả sang List
        }

        /// <summary>
        /// Lấy danh sách showtimes theo cinemaId
        /// </summary>
        public dynamic findAllByCinemaId(int cinemaId)
        {
            return db.Showtimes
                .Where(s => s.Status == true && s.CinemaId == cinemaId)
                .Select(s => new
                {
                    Id = s.Id,
                    Title = s.Movie.Title,
                    Description = s.Movie.Description,
                    Duration = s.Movie.Duration,
                    Genre = s.Movie.Genre,
                    ReleaseDate = s.Movie.ReleaseDate,
                    Age = s.Movie.Age,
                    Trailer = s.Movie.Trailer,
                    Director = s.Movie.Director,
                    Actor = s.Movie.Actor,
                    Publisher = s.Movie.Publisher,
                    Photo = s.Movie.Photo,
                    CinemaName = s.Cinema.Name,
                    ShowDate = s.ShowDate,
                    ShowTime = s.ShowDate.ToString("HH:mm"),
                    SubId = s.SubId,
                    RoomId = s.RoomId,
                    RoomName = s.Room.Name,
                    SubName = s.Sub.Name,
                    Status = s.Status
                })
                .ToList();
        }

        /// <summary>
        /// Tạo mới một showtime và set active
        /// </summary>
        public bool create(Showtime showtime)
        {
            showtime.Status = true;               // Mặc định active
            db.Showtimes.Add(showtime);
            return db.SaveChanges() > 0;
        }

        /// <summary>
        /// Cập nhật thông tin showtime
        /// </summary>
        public bool update(Showtime showtime)
        {
            db.Showtimes.Update(showtime);
            return db.SaveChanges() > 0;
        }

        /// <summary>
        /// Lấy danh sách showtimes trong ngày mai (dùng cho background service)
        /// </summary>
        public dynamic listMovieTomorrow()
        {
            var tomorrow = DateTime.Today.AddDays(1); // Ngày mai tính từ hôm nay
            return db.Showtimes
                .Where(s => s.Status == true && s.ShowDate.Date == tomorrow)
                .Select(s => new
                {
                    Id = s.Id,
                    Title = s.Movie.Title,
                    Description = s.Movie.Description,
                    Duration = s.Movie.Duration,
                    Genre = s.Movie.Genre,
                    ReleaseDate = s.Movie.ReleaseDate,
                    Age = s.Movie.Age,
                    Trailer = s.Movie.Trailer,
                    Director = s.Movie.Director,
                    Actor = s.Movie.Actor,
                    Publisher = s.Movie.Publisher,
                    Photo = s.Movie.Photo,
                    CinemaName = s.Cinema.Name,
                    ShowDate = s.ShowDate,
                    ShowTime = s.ShowDate.ToString("HH:mm"),
                    SubId = s.SubId,
                    roomId = s.RoomId,
                    RoomName = s.Room.Name,
                    SubName = s.Sub.Name,
                    Status = s.Status
                })
                .ToList();
        }
    }
}
