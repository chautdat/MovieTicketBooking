using System.ComponentModel.DataAnnotations;

namespace cinema.Models
{
    /// <summary>
    /// DTO để xác thực email với code
    /// </summary>
    public class VerifyEmailDto
    {
        [Required(ErrorMessage = "Email là bắt buộc")]
        [EmailAddress(ErrorMessage = "Email không hợp lệ")]
        public string Email { get; set; }
        
        [Required(ErrorMessage = "Mã xác thực là bắt buộc")]
        public string Code { get; set; }
    }
}
