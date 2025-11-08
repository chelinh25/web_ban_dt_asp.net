using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Phone
{
    public partial class login : System.Web.UI.Page
    {
        string db = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";
        SqlDataAdapter da;
        DataSet ds;
        DataTable dt;
        int pos = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) return;
            try
            {
                string kh = "select * from khachhang";
                da = new SqlDataAdapter(kh, db);
                ds = new DataSet();
                da.Fill(ds, "khachhang");
                dt = ds.Tables["khachhang"];
            }
            catch(SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }
        public void Login1_Authenticate(object sender, AuthenticateEventArgs e)
        {
            string ten = this.Login1.UserName;
            string matkhau = this.Login1.Password;
            string sql = "select * from khachhang where tendangnhap='" + ten + "' and matkhau = '" + matkhau + "'";
        DataTable table = new DataTable();
            if (ten == "admin" && matkhau == "123456")
            {
                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(sql, db);
                    da.Fill(table);
                }
                catch (SqlException err)
                {
                    Response.Write("<b>Error</b>" + err.Message + "<p/>");
                }
                if (table.Rows.Count != 0)
                {
                    Response.Cookies["tendangnhap"].Value = ten;
                    Server.Transfer("admin.aspx");
                }
                else this.Login1.FailureText = "Tên đăng nhập hay mật khẩu không đúng!";
            }
            else
            {
                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(sql, db);
                    da.Fill(table);
                }
                catch (SqlException err)
                {
                    Response.Write("<b>Error</b>" + err.Message + "<p/>");
                }
                if (table.Rows.Count != 0)
                {
                    Response.Cookies["tendangnhap"].Value = ten;
                    Response.Redirect("index.aspx?User=" + ten);
                    Response.Redirect("giohang.aspx?User=" + ten);
                    Server.Transfer("sanpham.aspx");
                }
                else this.Login1.FailureText = "Tên đăng nhập hay mật khẩu không đúng!";

            }


        }
    }
}