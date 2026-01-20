using cinema.Helpers;                  // Chứa các helper như MailHelper, SMSHelper
using cinema.Models;                   // Định nghĩa model Payment, Email
using cinema.Services;                 // Import PaymentService chứa logic nghiệp vụ thanh toán
using Microsoft.AspNetCore.Mvc;         // Cung cấp Controller, attribute cho API
using System;                          // Cho DateTime và Exception
using Microsoft.Extensions.Options;
using System.Collections.Generic;

namespace cinema.Controllers
{
    [Route("api/payment")]           // Base route cho các endpoint thanh toán
    [ApiController]                    // Kích hoạt tính năng API Controller (model binding, validation)
    public class PaymentController : ControllerBase
    {
        private readonly PaymentService _paymentService; // Service xử lý logic Payment (CRUD)
        private readonly MailHelper _mailHelper;         // Helper gửi email (SendGrid, SMTP...)
        private readonly SMSHelper _smsHelper;           // Helper gửi SMS (Twilio, etc.)
        private readonly ZaloPayService _zaloPayService;
        private readonly ILogger<PaymentController> _logger;

        // Dependency Injection: inject các service và helper cần thiết
        public PaymentController(
            PaymentService paymentService,
            MailHelper mailHelper,
            SMSHelper smsHelper,
            ZaloPayService zaloPayService,
            ILogger<PaymentController> logger)
        {
            _paymentService = paymentService;
            _mailHelper = mailHelper;
            _smsHelper = smsHelper;
            _zaloPayService = zaloPayService;
            _logger = logger;
        }

        // GET /api/payment/findAll
        [HttpGet("findAll")]
        [Produces("application/json")]     // Trả về JSON
        public IActionResult findAll()
        {
            try
            {
                // Lấy danh sách tất cả payment từ service
                var list = _paymentService.findAll();
                return Ok(list);                // 200 + JSON danh sách
            }
            catch (Exception ex)
            {
                // 400 + message lỗi
                return BadRequest(ex.Message);
            }
        }

        // GET /api/payment/history?email=someone@example.com
        [HttpGet("history")]
        [Produces("application/json")]
        public IActionResult history([FromQuery] string email)
        {
            if (string.IsNullOrWhiteSpace(email))
            {
                return BadRequest(ApiResponse.Fail("Thiếu email để tra cứu lịch sử."));
            }
            try
            {
                var history = _paymentService.findByEmail(email);
                return Ok(ApiResponse.Success("Lấy lịch sử đặt vé thành công", history));
            }
            catch (Exception ex)
            {
                return BadRequest(ApiResponse.Fail("Không lấy được lịch sử đặt vé", ex.Message));
            }
        }

        // POST /api/payment/create
        [HttpPost("create")]
        [Produces("application/json")]
        [Consumes("application/json")]   // Nhận JSON body bind vào model Payment
        public IActionResult create([FromBody] Payment payment)
        {
            // Gán thời gian tạo và status mặc định
            payment.Created = DateTime.Now;
            payment.Status = true;
            // Đảm bảo các giá trị không null
            payment.TransactionNo ??= $"TXN-{DateTime.Now:yyyyMMddHHmmss}";
            payment.Qr ??= "";
            payment.Description ??= "Thanh toán vé xem phim";
            try
            {
                // Gọi service lưu payment, trả về true/false
                bool status = _paymentService.create(payment);
                return Ok(new
                {
                    Status = status,          // Trạng thái thành công hay không
                    Id = payment.Id          // ID payment vừa tạo
                });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        // GET /api/payment/findById/{id}
        [HttpGet("findById/{id}")]
        [Produces("application/json")]
        public IActionResult findById(int id)
        {
            try
            {
                // Tìm payment theo ID
                var payment = _paymentService.findById(id);
                return Ok(payment);          // 200 + đối tượng Payment
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        [HttpGet("by-transaction/{transNo}")]
        [Produces("application/json")]
        public IActionResult getByTransaction(string transNo)
        {
            try
            {
                var payment = _paymentService.findByTransactionNo(transNo);
                if (payment == null)
                {
                    return NotFound(ApiResponse.Fail("Không tìm thấy giao dịch"));
                }
                return Ok(ApiResponse.Success(string.Empty, new
                {
                    payment.Id,
                    payment.BookingId,
                    payment.PaymentType,
                    payment.TransactionNo,
                    payment.Status,
                    payment.Price
                }));
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Lỗi lấy thông tin giao dịch");
                return StatusCode(500, ApiResponse.Fail("Lỗi hệ thống", ex.Message));
            }
        }

        // POST /api/payment/sendMail
        [HttpPost("sendMail")]
        [Produces("application/json")]
        [Consumes("application/json")]
        public IActionResult sendMail([FromBody] Email email)
        {
            try
            {
                // Dùng MailHelper để gửi email, trả về true/false
                bool result = _mailHelper.Send(
                    email.From,
                    email.To,
                    email.Subject,
                    email.Content);
                return Ok(new { Status = result });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        // GET /api/payment/sendSMS?body=...
        [HttpGet("sendSMS")]
        [Produces("application/json")]
        public IActionResult sendSMS(string body)
        {
            try
            {
                // Gọi SMSHelper để gửi tin nhắn, trả về true/false
                bool result = _smsHelper.sendSMS(body);
                return Ok(new { Status = result });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        // POST /api/payment/zalopay/create
        [HttpPost("zalopay/create")]
        [Produces("application/json")]
        public async Task<IActionResult> CreateZaloPayOrder([FromBody] ZaloPayCreateRequest req)
        {
            // BookingId có thể = 0 vì ZaloPay tạo order trước, booking tạo sau khi thanh toán thành công
            if (req == null || req.Amount <= 0 || string.IsNullOrWhiteSpace(req.AppUser))
            {
                return BadRequest(ApiResponse.Fail("Dữ liệu tạo đơn ZaloPay không hợp lệ"));
            }
            try
            {
                var result = await _zaloPayService.CreateOrderAsync(req.BookingId, req.Amount, req.AppUser, req.ReturnUrl ?? string.Empty);
                return Ok(ApiResponse.Success("Tạo đơn ZaloPay thành công", result));
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Create ZaloPay order error");
                return StatusCode(500, ApiResponse.Fail("Tạo đơn ZaloPay thất bại", ex.Message));
            }
        }

        // POST /api/payment/zalopay/callback
        [HttpPost("zalopay/callback")]
        public async Task<IActionResult> ZaloPayCallback([FromForm] Dictionary<string, string> form)
        {
            try
            {
                var ok = await _zaloPayService.HandleCallbackAsync(form);
                if (ok)
                {
                    return Ok(new { return_code = 1, return_message = "ok" });
                }
                return Ok(new { return_code = -1, return_message = "fail" });
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "ZaloPay callback error");
                return Ok(new { return_code = -1, return_message = "error" });
            }
        }

        // DELETE /api/payment/delete/{id}
        [HttpDelete("delete/{id}")]
        public IActionResult Delete(int id)
        {
            try
            {
                bool success = _paymentService.delete(id);
                if (success)
                {
                    return Ok(ApiResponse.Success("Đã xóa giao dịch"));
                }
                return BadRequest(ApiResponse.Fail("Không tìm thấy giao dịch"));
            }
            catch (Exception ex)
            {
                return BadRequest(ApiResponse.Fail("Xóa thất bại", ex.Message));
            }
        }
    }
}
