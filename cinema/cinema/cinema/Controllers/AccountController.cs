using cinema.Models;
using cinema.Services;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json.Converters;
using Newtonsoft.Json;
using System.Diagnostics;
using cinema.Helpers;
using System.ComponentModel.DataAnnotations;

namespace cinema.Controllers
{
    // Đánh dấu đây là một API controller và định nghĩa route base cho các endpoint
    [Route("api/account")]
    [ApiController]
    public class AccountController : ControllerBase
    {
        // Dịch vụ quản lý tài khoản (business logic liên quan đến Account)
        private readonly AccountService _accountService;
        // Hỗ trợ gửi email (xác minh, thông báo...)
        private readonly MailHelper _mailHelper;
        // Lấy thông tin về môi trường chạy (đường dẫn, wwwroot...)
        private readonly IWebHostEnvironment _webHostEnvironment;

        // Constructor dùng Dependency Injection để lấy các service cần thiết
        public AccountController(AccountService accountService, MailHelper mailHelper, IWebHostEnvironment webHostEnvironment)
        {
            _accountService = accountService;
            _mailHelper = mailHelper;
            _webHostEnvironment = webHostEnvironment;
        }

        // POST api/account/login
        // Xử lý đăng nhập bằng email và password
        [HttpPost("login")]
        [Produces("application/json")]
        [Consumes("application/json")]
        public IActionResult Login([FromBody] AccountLoginDto dto)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ApiResponse.Fail("Email và mật khẩu là bắt buộc"));
            }

            try
            {
                var account = _accountService.findByEmail(dto.Email);
                if (account == null)
                {
                    return NotFound(ApiResponse.Fail("Tài khoản không tồn tại"));
                }

                var isValid = _accountService.checkLogin(dto.Email, dto.Password);
                if (!isValid)
                {
                    return Unauthorized(ApiResponse.Fail("Sai mật khẩu hoặc tài khoản"));
                }

                var role = account.Role;
                return Ok(ApiResponse.Success("Đăng nhập thành công", new { 
                    Id = account.Id,
                    Username = account.Username,
                    Email = account.Email,
                    Phone = account.Phone,
                    Birthday = account.Birthday?.ToString("dd/MM/yyyy"),
                    Gender = account.Gender,
                    Role = role,
                    Verify = account.Verify
                }));
            }
            catch (Exception ex)
            {
                return StatusCode(500, ApiResponse.Fail("Lỗi hệ thống", ex.Message));
            }
        }

        // GET api/account/findAll
        // Lấy danh sách tất cả tài khoản
        [HttpGet("findAll")]
        [Produces("application/json")]
        public IActionResult FindAll()
        {
            try
            {
                // Gọi service để truy vấn toàn bộ account
                return Ok(_accountService.findAll());
            }
            catch (Exception ex)
            {
                // Trả về lỗi cùng message chi tiết
                return BadRequest(ex.Message);
            }
        }

        // GET api/account/findById/{id}
        // Lấy thông tin tài khoản theo ID
        [HttpGet("findById/{id}")]
        [Produces("application/json")]
        public IActionResult FindById(int id)
        {
            try
            {
                return Ok(_accountService.findByAccountId(id));
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        // POST api/account/register
        // Đăng ký tài khoản mới và gửi email xác thực
        [HttpPost("register")]
        [Produces("application/json")]
        [Consumes("application/json")]
        public IActionResult Register([FromBody] Account account)
        {
            // Mặc định role=1 (user), Verify=1 (tự động xác minh), Created=ngày hiện tại
            account.Role = 1;
            account.Verify = 1;  // TỰ ĐỘNG XÁC THỰC - không cần verify email
            account.Created = DateTime.Now;
            
            // Tạo mã xác thực 6 số ngẫu nhiên
            var random = new Random();
            account.Securitycode = random.Next(100000, 999999).ToString();
            
            if (!ModelState.IsValid)
            {
                var errors = ModelState.Values
                    .SelectMany(v => v.Errors)
                    .Select(e => e.ErrorMessage)
                    .ToList();
                
                return BadRequest(ApiResponse.Fail("Dữ liệu không hợp lệ: " + string.Join(", ", errors)));
            }

            try
            {
                var status = _accountService.register(account);
                
                if (status)
                {
                    // Gửi email xác thực
                    var verifyLink = $"http://localhost:4200/verify?email={account.Email}&code={account.Securitycode}";
                    var emailContent = $@"
                        <div style='font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;'>
                            <h2 style='color: #667eea;'>Xác thực tài khoản DOP Cinema</h2>
                            <p>Xin chào <strong>{account.Username}</strong>,</p>
                            <p>Cảm ơn bạn đã đăng ký tài khoản tại DOP Cinema. Vui lòng click vào nút bên dưới để xác thực email của bạn:</p>
                            <div style='text-align: center; margin: 30px 0;'>
                                <a href='{verifyLink}' 
                                   style='background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
                                          color: white; 
                                          padding: 15px 40px; 
                                          text-decoration: none; 
                                          border-radius: 8px; 
                                          display: inline-block;
                                          font-weight: bold;'>
                                    Xác thực tài khoản
                                </a>
                            </div>
                            <p style='color: #666; font-size: 14px;'>Hoặc copy link sau vào trình duyệt:</p>
                            <p style='background: #f5f5f5; padding: 10px; border-radius: 4px; word-break: break-all;'>
                                {verifyLink}
                            </p>
                            <p style='color: #999; font-size: 12px; margin-top: 30px;'>
                                Nếu bạn không đăng ký tài khoản này, vui lòng bỏ qua email này.
                            </p>
                        </div>
                    ";
                    
                    Console.WriteLine($"[EMAIL] Attempting to send verification email to {account.Email}");
                    Console.WriteLine($"[EMAIL] Verify link: {verifyLink}");
                    
                    var emailSent = _mailHelper.Send(
                        "chautdat1109@gmail.com", 
                        account.Email, 
                        "Xác thực tài khoản DOP Cinema", 
                        emailContent
                    );
                    
                    Console.WriteLine($"[EMAIL] Email sent status: {emailSent}");
                    
                    if (!emailSent)
                    {
                        Console.WriteLine($"[EMAIL] WARNING: Failed to send email to {account.Email}");
                    }
                }
                
                return Ok(ApiResponse.Success(
                    status ? "Đăng ký thành công! Vui lòng kiểm tra email để xác thực tài khoản." : "Đăng ký thất bại", 
                    new { Status = status }
                ));
            }
            catch (Exception ex)
            {
                return BadRequest(ApiResponse.Fail(ex.Message));
            }
        }

        // POST api/account/sendMail
        // Gửi email (ví dụ xác minh, đặt lại mật khẩu)
        [HttpPost("sendMail")]
        [Produces("application/json")]
        [Consumes("application/json")]
        public IActionResult SendMail([FromBody] Email email)
        {
            try
            {
                // Dùng MailHelper để gửi mail, trả về true/false
                return Ok(new { Status = _mailHelper.Send(email.From, email.To, email.Subject, email.Content) });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        // POST api/account/verify
        // Xác thực email bằng mã security code
        [HttpPost("verify")]
        [Produces("application/json")]
        [Consumes("application/json")]
        public IActionResult VerifyEmail([FromBody] VerifyEmailDto dto)
        {
            try
            {
                var account = _accountService.findByEmail(dto.Email);
                
                if (account == null)
                {
                    return NotFound(ApiResponse.Fail("Tài khoản không tồn tại"));
                }
                
                if (account.Verify == 1)
                {
                    return Ok(ApiResponse.Success("Tài khoản đã được xác thực trước đó"));
                }
                
                if (account.Securitycode != dto.Code)
                {
                    return BadRequest(ApiResponse.Fail("Mã xác thực không đúng"));
                }
                
                // Cập nhật verify = 1
                account.Verify = 1;
                var status = _accountService.update(account);
                
                if (status)
                {
                    return Ok(ApiResponse.Success("Xác thực email thành công! Bạn có thể đăng nhập ngay."));
                }
                else
                {
                    return StatusCode(500, ApiResponse.Fail("Lỗi khi cập nhật trạng thái xác thực"));
                }
            }
            catch (Exception ex)
            {
                return BadRequest(ApiResponse.Fail(ex.Message));
            }
        }

        // PUT api/account/update
        // Cập nhật thông tin tài khoản, bao gồm hash mật khẩu mới
        [HttpPut("update")]
        [Produces("application/json")]
        [Consumes("application/json")]
        public IActionResult Update([FromBody] Account account)
        {
            try
            {
                var status = _accountService.update(account);
                return Ok(ApiResponse.Success(status ? "Cập nhật thành công" : "Cập nhật thất bại", new { Status = status }));
            }
            catch (Exception ex)
            {
                return BadRequest(ApiResponse.Fail(ex.Message));
            }
        }

        // DELETE api/account/delete/{id}
        [HttpDelete("delete/{id}")]
        public IActionResult Delete(int id)
        {
            try
            {
                return Ok(ApiResponse.Success(_accountService.delete(id) ? "Đã xóa (không hoạt động)" : "Xóa thất bại"));
            }
            catch (Exception ex)
            {
                return BadRequest(ApiResponse.Fail(ex.Message));
            }
        }

        // GET api/account/verify?email=...
        // Xác minh tài khoản bằng email (link verify)
        [HttpGet("verify")]
        public IActionResult Verify([FromQuery] string email)
        {
            try
            {
                // Gọi async nhưng không await để trả nhanh, service tự xử lý
                var status = _accountService.VerifyAccountAsync(email);
                return Ok(new { Status = status });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        // GET api/account/findByEmail/{email}
        // Tìm tài khoản theo email
        [HttpGet("findByEmail/{email}")]
        [Produces("application/json")]
        public IActionResult FindByEmail(string email)
        {
            try
            {
                return Ok(_accountService.findByEmail(email));
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }
    }
}
