using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.Net;

namespace Phone
{
    public partial class contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                // Gửi email
                MailMessage mailMessage = new MailMessage();
                mailMessage.From = new MailAddress("your-email@example.com"); // Địa chỉ email của bạn
                mailMessage.To.Add("recipient@example.com"); // Địa chỉ email của người nhận
                mailMessage.Subject = "Contact Form Submission";
                mailMessage.Body = "Name: " + txtName.Text + "\n";
                mailMessage.Body += "Email: " + txtEmail.Text + "\n";
                mailMessage.Body += "Message: \n" + txtMessage.Text;

                // Cấu hình SMTP client
                SmtpClient smtpClient = new SmtpClient("smtp.example.com"); // SMTP server của bạn
                smtpClient.Port = 587; // Cổng SMTP
                smtpClient.Credentials = new NetworkCredential("trankimthinh23.com", "your-password"); // Thay thế email và mật khẩu của bạn
                smtpClient.EnableSsl = true; // Kích hoạt SSL/TLS

                // Gửi email
                smtpClient.Send(mailMessage);

                // Hiển thị thông báo thành công
                lblMessage.Text = "Your message has been sent successfully!";
                lblMessage.Visible = true;

                // Xóa dữ liệu từ các trường nhập
                ClearFields();
            }
            catch (Exception ex)
            {
                // Hiển thị thông báo lỗi nếu có lỗi xảy ra
                lblMessage.Text = "An error occurred while sending your message. Please try again later.";
                lblMessage.Visible = true;
            }
        }

        private void ClearFields()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtMessage.Text = "";
        }
    }
}
}