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
    public partial class giohang : System.Web.UI.Page
    {
        string stcn = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            try
            {
                string us = Request.QueryString["Use"];
                if (string.IsNullOrEmpty(us))
                {
                    this.Label1.Text = "Bạn cần đăng nhập để xem giỏ hàng";
                    GridView1.Visible = false;
                }
                else
                {
                    GridView1.Visible = true;
                    string q = "SELECT d.MaHang, tenhang, dongia, soluong, soluong * dongia AS thanhtien " +
                               "FROM donhang d JOIN mathang m ON m.mahang = d.mahang " +
                               "WHERE tendangnhap = @tendangnhap";

                    using (SqlConnection conn = new SqlConnection(stcn))
                    {
                        using (SqlCommand cmd = new SqlCommand(q, conn))
                        {
                            cmd.Parameters.AddWithValue("@tendangnhap", us);

                            SqlDataAdapter da = new SqlDataAdapter(cmd);
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            this.GridView1.DataSource = dt;
                            this.GridView1.DataBind();

                            double tong = 0;
                            foreach (DataRow row in dt.Rows)
                            {
                                double thanhtien = Convert.ToDouble(row["thanhtien"]);
                                tong += thanhtien;
                            }
                            this.Label1.Text = "Tổng thành tiền: " + tong + " đồng";
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }
    }
}
