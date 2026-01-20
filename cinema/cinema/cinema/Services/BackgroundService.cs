using System;
using System.Threading;
using System.Threading.Tasks;
using cinema.Services;               // Cho FollowService, ShowTimeService
using cinema.Helpers;                // Cho MailHelper
using Microsoft.Extensions.DependencyInjection; // Cho IServiceScopeFactory và CreateScope()
using Microsoft.Extensions.Hosting;  // Cho BackgroundService
using Microsoft.Extensions.Logging;
using cinema;  // Cho ILogger<T>

/// <summary>
/// Dịch vụ nền (hosted service) chạy định kỳ để gửi email thông báo suất chiếu ngày mai
/// </summary>
public class MyBackgroundService : BackgroundService
{
    private readonly ILogger<MyBackgroundService> _logger;       // Ghi log hoạt động của service
    private readonly IServiceScopeFactory _serviceScopeFactory;    // Tạo scope cho các service scoped

    /// <summary>
    /// Inject logger và service scope factory
    /// </summary>
    public MyBackgroundService(
        ILogger<MyBackgroundService> logger,
        IServiceScopeFactory serviceScopeFactory)
    {
        _logger = logger;
        _serviceScopeFactory = serviceScopeFactory;
    }

    /// <summary>
    /// Hàm chính chạy liên tục cho đến khi bị hủy
    /// </summary>
    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        _logger.LogInformation("Background Service is starting.");

        // Vòng lặp chạy cho đến khi token stop được yêu cầu
        while (!stoppingToken.IsCancellationRequested)
        {
            _logger.LogInformation("Background Service is doing work.");

            // Tạo một scope mới để lấy các service scoped
            using (var scope = _serviceScopeFactory.CreateScope())
            {
                // Lấy các service cần thiết từ container
                var followService = scope.ServiceProvider.GetRequiredService<FollowService>();
                var showTimeService = scope.ServiceProvider.GetRequiredService<ShowTimeService>();
                var mailHelper = scope.ServiceProvider.GetRequiredService<MailHelper>();

                // Lấy danh sách người dùng đang follow (theo dõi phim/rạp)
                var follows = followService.findAll();

                // Với mỗi user, tạo email HTML chứa lịch chiếu ngày mai
                foreach (var follow in follows)
                {
                    // Khởi tạo chuỗi HTML cho từng showtime
                    var showTimeHTML = string.Empty;
                    foreach (var showTime in showTimeService.listMovieTomorrow())
                    {
                        // Tạo dòng table chứa thông tin phim, poster và thời gian chiếu
                        showTimeHTML += $"<tr>" +
                                        $"<td style='padding:10px; vertical-align:top;'>" +
                                            $"<h3>{showTime.Title}</h3>" +
                                        $"</td>" +
                                        $"<td style='padding:10px; text-align:center;'>" +
                                            $"<img src='{showTime.Photo}' height='200' width='200' style='border:1px solid #ddd; border-radius:5px;'/>" +
                                        $"</td>" +
                                        $"<td style='padding:10px; text-align:center;'>Suất chiếu: {showTime.ShowDate} {showTime.ShowTime}</td>" +
                                    $"</tr>";
                    }

                    // Kết hợp HTML vào body email
                    var body =
                        "<div style='border:1px solid #ccc; padding:20px; max-width:600px; margin:auto; font-family:Arial;'>" +
                        "<h2>Các bộ phim sẽ chiếu vào ngày mai</h2>" +
                        "<hr style='border:none; border-top:1px solid #eee;'/>" +
                        "<table style='width:100%; border-collapse:collapse;'>" + showTimeHTML + "</table>" +
                        "<a href='http://localhost:4200/cinema' style='display:inline-block; margin-top:20px; padding:10px 20px; background-color:#007BFF; color:#fff; text-decoration:none; border-radius:5px;'>Đặt vé ngay</a>" +
                        "</div>";

                    // Gửi email cho user
                    mailHelper.Send(
                        from: "chautdat1109@gmail.com",       // Email của bạn
                        to: follow.Email,                     // Email người nhận
                        subject: "Thông báo lịch chiếu phim ngày mai",
                        content: body);                       // Nội dung HTML
                }
            }

            // Đợi 24 giờ trước khi lặp lại
            await Task.Delay(TimeSpan.FromDays(1), stoppingToken);
        }

        _logger.LogInformation("Background Service is stopping.");
    }

    /// <summary>
    /// Ghi log khi service dừng
    /// </summary>
    public override Task StopAsync(CancellationToken stoppingToken)
    {
        _logger.LogInformation("Background Service is stopping.");
        return base.StopAsync(stoppingToken);
    }
}
