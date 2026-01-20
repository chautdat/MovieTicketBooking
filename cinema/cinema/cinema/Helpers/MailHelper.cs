using System;
using System.Diagnostics;     // Cho Debug.WriteLine
using System.Net;            // Cho NetworkCredential
using System.Net.Mail;       // Cho SmtpClient và MailMessage

namespace cinema
{
    /// <summary>
    /// MailHelper: hỗ trợ gửi email thông qua SMTP (ví dụ Gmail SMTP)
    /// </summary>
    public class MailHelper
    {
        /// <summary>
        /// Gửi email từ địa chỉ "from" đến "to" với chủ đề và nội dung cung cấp.
        /// </summary>
        /// <param name="from">Địa chỉ email người gửi (có thể trùng username SMTP)</param>
        /// <param name="to">Địa chỉ email người nhận</param>
        /// <param name="subject">Chủ đề email</param>
        /// <param name="content">Nội dung email (HTML hoặc text)</param>
        /// <returns>true nếu gửi thành công, false nếu có lỗi</returns>
        public bool Send(string from, string to, string subject, string content)
        {
            try
            {
                // Cấu hình SMTP server (Gmail)
                var host = "smtp.gmail.com";
                var port = 587;                      // Port TLS/STARTTLS
                var username = "chautdat1109@gmail.com"; // Username SMTP (email)
                var password = "iokrttmgyifvgeaq"; // App Password mới từ Google
                var enableSsl = true;                // Bật SSL/TLS cho Gmail

                // Khởi tạo SmtpClient với cấu hình trên
                var smtpClient = new SmtpClient
                {
                    Host = host,
                    Port = port,
                    EnableSsl = enableSsl,
                    Credentials = new NetworkCredential(username, password)
                };

                // Tạo MailMessage chứa từ, đến, chủ đề, nội dung
                var mailMessage = new MailMessage(from, to)
                {
                    Subject = subject,
                    Body = content,
                    IsBodyHtml = true // Cho phép nội dung HTML
                };

                // Gửi email (đồng bộ)
                smtpClient.Send(mailMessage);
                Console.WriteLine($"[MailHelper] Email sent successfully to {to}");
                return true;
            }
            catch (Exception ex)
            {
                // Ghi log lỗi để debug, không ném tiếp để tránh crash
                Console.WriteLine($"[MailHelper] ERROR sending email to {to}: {ex.Message}");
                Console.WriteLine($"[MailHelper] Stack trace: {ex.StackTrace}");
                Debug.WriteLine($"Error sending email: {ex.Message}");
                return false; // Trả về thất bại
            }
        }
    }

    /// <summary>
    /// Model đơn giản để truyền dữ liệu email (From, To, Subject, Content)
    /// </summary>
    public class Email
    {
        public string From { get; set; }    // Địa chỉ người gửi
        public string To { get; set; }      // Địa chỉ người nhận
        public string Subject { get; set; } // Chủ đề email
        public string Content { get; set; } // Nội dung email (HTML/text)
    }
}
