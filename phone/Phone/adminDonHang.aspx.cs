using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Phone
{
    public partial class adminDonHang : System.Web.UI.Page
    {
        string db = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) return;
            LoadData();
        }

        private void LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(db))
                {
                    string g = "SELECT * FROM mathang";
                    SqlDataAdapter da = new SqlDataAdapter(g, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            TextBox txtMahang = (TextBox)GridView1.FooterRow.FindControl("txtMahang");
            TextBox txtTenhang = (TextBox)GridView1.FooterRow.FindControl("txtTenhang");
            TextBox txtDongia = (TextBox)GridView1.FooterRow.FindControl("txtDongia");
            TextBox txtMaloai = (TextBox)GridView1.FooterRow.FindControl("txtMaloai");
            FileUpload fileUploadHinh = (FileUpload)GridView1.FooterRow.FindControl("fileUploadHinh");

            string mahang = txtMahang.Text;
            string tenhang = txtTenhang.Text;
            string dongia = txtDongia.Text;
            string maloai = txtMaloai.Text;
            string hinh = "";

            if (fileUploadHinh.HasFile)
            {
                string fileName = Path.GetFileName(fileUploadHinh.PostedFile.FileName);
                fileUploadHinh.SaveAs(Server.MapPath("/img/") + fileName);
                hinh = "/img/" + fileName;
            }

            string q = "INSERT INTO mathang (mahang, tenhang,mota, dongia, maloai, hinh) VALUES (@mahang, @tenhang,null, @dongia, @maloai, @hinh)";
            using (SqlConnection conn = new SqlConnection(db))
            {
                using (SqlCommand cmd = new SqlCommand(q, conn))
                {
                    cmd.Parameters.AddWithValue("@mahang", mahang);
                    cmd.Parameters.AddWithValue("@tenhang", tenhang);
                    cmd.Parameters.AddWithValue("@dongia", dongia);
                    cmd.Parameters.AddWithValue("@maloai", maloai);
                    cmd.Parameters.AddWithValue("@hinh", hinh);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            LoadData();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadData();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadData();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = GridView1.Rows[e.RowIndex];
            string mahang = (row.FindControl("txtMahangEdit") as TextBox).Text;
            string tenhang = (row.FindControl("txtTenhangEdit") as TextBox).Text;
            string dongia = (row.FindControl("txtDongiaEdit") as TextBox).Text;
            string maloai = (row.FindControl("txtMaloaiEdit") as TextBox).Text;
            FileUpload fileUploadHinh = (FileUpload)row.FindControl("fileUploadHinhEdit");

            string hinh = (row.FindControl("lblHinh") as Label)?.Text;

            if (fileUploadHinh.HasFile)
            {
                string fileName = Path.GetFileName(fileUploadHinh.PostedFile.FileName);
                fileUploadHinh.SaveAs(Server.MapPath("/img/") + fileName);
                hinh = "/img/" + fileName;
            }

            string q = "UPDATE mathang SET tenhang=@tenhang, dongia=@dongia, maloai=@maloai, hinh=@hinh WHERE mahang=@mahang";
            using (SqlConnection conn = new SqlConnection(db))
            {
                using (SqlCommand cmd = new SqlCommand(q, conn))
                {
                    cmd.Parameters.AddWithValue("@mahang", mahang);
                    cmd.Parameters.AddWithValue("@tenhang", tenhang);
                    cmd.Parameters.AddWithValue("@dongia", dongia);
                    cmd.Parameters.AddWithValue("@maloai", maloai);
                    cmd.Parameters.AddWithValue("@hinh", hinh);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            GridView1.EditIndex = -1;
            LoadData();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int rowIndex = e.RowIndex;
                if (rowIndex >= 0 && rowIndex < GridView1.Rows.Count)
                {
                    string mahang = GridView1.DataKeys[rowIndex].Value.ToString();
                    string q = "DELETE FROM mathang WHERE mahang=@mahang";
                    using (SqlConnection conn = new SqlConnection(db))
                    {
                        using (SqlCommand cmd = new SqlCommand(q, conn))
                        {
                            cmd.Parameters.AddWithValue("@mahang", mahang);
                            conn.Open();
                            cmd.ExecuteNonQuery();
                        }
                    }
                    LoadData();
                    Response.Write("<script>alert('Xóa thành công!');</script>");
                }
                else
                {
                    // Log or handle the case when the row index is out of range
                    // For example:
                    Response.Write("Row index is out of range.");
                }
            }
            catch (Exception ex)
            {
                // Handle the exception
                // For example:
                Response.Write("An error occurred: " + ex.Message);
            }
        }
    }
}
