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
    public partial class admin : System.Web.UI.Page
    {
        
        xuly kn = new xuly();
        string db = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";


        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) return;
            try {
                string g = "select loaihang.* from loaihang";
                this.GridView1.DataSource = kn.getdata(g);
                this.GridView1.DataBind();
            }
            catch(SqlException ex)
            {
                Response.Write(ex.Message);
            }

            if (!IsPostBack)
            {
                BindGridView();
            }
        }

        private void BindGridView()
        {
            try
            {
                string query = "SELECT * FROM loaihang";
                GridView1.DataSource = kn.getdata(query);
                GridView1.DataBind();
            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                // Check if the RowIndex is valid
                if (e.RowIndex >= 0 && e.RowIndex < GridView1.Rows.Count)
                {
                    // Check if DataKeys is not null and has the correct value
                    if (GridView1.DataKeys[e.RowIndex] != null)
                    {
                        string maloai = GridView1.DataKeys[e.RowIndex].Value.ToString();
                        string q = "delete from loaihang where maloai = @maloai";

                        // Use parameterized query to prevent SQL injection
                        using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True"))
                        {
                            using (SqlCommand cmd = new SqlCommand(q, conn))
                            {
                                cmd.Parameters.AddWithValue("@maloai", maloai);
                                conn.Open();
                                int kq = cmd.ExecuteNonQuery();

                                if (kq > 0)
                                {
                                    Response.Write("<script>function showAlert() {var alertElement = document.getElementById('alert'); alertElement.classList.add('show');setTimeout(function() {alertElement.classList.remove('show');}, 3000);}window.onload = function() {showAlert();};</ script > ");
                                    BindGridView();
                                }
                                else
                                {
                                    Response.Write("<script>alert('Không thể xóa');</script>");
                                }
                            }
                        }
                    }
                    else
                    {
                        Response.Write("<script>alert('DataKeys không hợp lệ');</script>");
                    }
                }
                else
                {
                    Response.Write("<script>alert('RowIndex không hợp lệ');</script>");
                }
            }
            catch (ArgumentOutOfRangeException ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Lỗi: " + ex.Message + "');</script>");
            }
        }




        protected void Button1_Click(object sender, EventArgs e)
        {
            TextBox txtmaloai = (TextBox)GridView1.FooterRow.FindControl("txtmaloai");
            TextBox txttenloai = (TextBox)GridView1.FooterRow.FindControl("txttenloai");
            string maloai = txtmaloai.Text;
            string tenloai = txttenloai.Text;

            string q = "INSERT INTO loaihang VALUES ('"+maloai+"','"+tenloai+"','null')";
            int kq = kn.kn(q);
            if (kq > 0)
            {
                Response.Write("<script>alert('update successful');</script>");
                BindGridView();
            }
            else
            {
                Response.Write("<script>alert('fail to add');</script>");
            }

        }

        private void LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(db))
                {
                    string g = "SELECT * FROM loaihang";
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
    }
}
    