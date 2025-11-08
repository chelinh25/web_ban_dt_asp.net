using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Phone
{
    public partial class chitietsp : System.Web.UI.Page
    {
        int pos;

        string db = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) return;
            string q;
            if (Context.Items["mh"] == null)
                q = "SELECT * FROM mathang WHERE mahang = 'MH01'";
            else
            {
                string mahang = Context.Items["mh"].ToString();
                q = "SELECT * FROM mathang WHERE mahang = @mahang";
            }
            try
            {
                using (SqlConnection con = new SqlConnection(db))
                {
                    con.Open();
                    using (SqlDataAdapter da = new SqlDataAdapter(q, con))
                    {
                        if (Context.Items["mh"] != null)
                        {
                            da.SelectCommand.Parameters.AddWithValue("@mahang", Context.Items["mh"].ToString());
                        }
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        this.DataList1.DataSource = dt;
                        this.DataList1.DataBind();
                    }
                }
            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            pos = pos + 1;
            this.lbrelSL.Text = pos.ToString();
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Button mua = (Button)sender;
            string mahang = mua.CommandArgument.ToString();

            string soluong = TextBox1.Text;
            if (Request.Cookies["tendangnhap"] == null)
            {
                Response.Write("<script>alert('Please log in to add items to your cart.');</script>");
                return;
            }

            string ten = Request.Cookies["tendangnhap"].Value;
            string slT = TextBox1.Text;
            int sl = int.Parse(slT);
            using (SqlConnection con = new SqlConnection(db))
            {
                con.Open();
                string query = "SELECT * FROM donhang WHERE tendangnhap = @tendangnhap AND mahang = @mahang";
                using (SqlCommand command = new SqlCommand(query, con))
                {
                    command.Parameters.AddWithValue("@tendangnhap", ten);
                    command.Parameters.AddWithValue("@mahang", mahang);
                    SqlDataReader reader = command.ExecuteReader();

                    if (reader.Read())
                    {
                        reader.Close();
                        command.CommandText = "UPDATE donhang SET soluong = soluong + @soluong WHERE tendangnhap = @tendangnhap AND mahang = @mahang";
                        command.Parameters.Clear();
                        command.Parameters.AddWithValue("@tendangnhap", ten);
                        command.Parameters.AddWithValue("@mahang", mahang);
                        command.Parameters.AddWithValue("@soluong", sl);
                    }
                    else
                    {
                        reader.Close();
                        command.CommandText = "INSERT INTO donhang (tendangnhap, mahang, soluong) VALUES (@tendangnhap, @mahang, @soluong)";
                        command.Parameters.Clear();
                        command.Parameters.AddWithValue("@tendangnhap", ten);
                        command.Parameters.AddWithValue("@mahang", mahang);
                        command.Parameters.AddWithValue("@soluong", sl);
                    }

                    try
                    {
                        command.ExecuteNonQuery();
                        Response.Write("<script>alert('Product added to cart successfully.');</script>");
                    }
                    catch (SqlException ex)
                    {
                        Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                    }
                }
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            Button mua = (Button)sender;
            string mahang = mua.CommandArgument.ToString();

            string soluong = TextBox1.Text;
            if (Request.Cookies["tendangnhap"] == null)
            {
                Response.Write("<script>alert('Please log in to add items to your cart.');</script>");
                return;
            }

            string ten = Request.Cookies["tendangnhap"].Value;
            string slT = TextBox1.Text;
            int sl = int.Parse(slT);
            using (SqlConnection con = new SqlConnection(db))
            {
                con.Open();
                string query = "SELECT * FROM donhang WHERE tendangnhap = @tendangnhap AND mahang = @mahang";
                using (SqlCommand command = new SqlCommand(query, con))
                {
                    command.Parameters.AddWithValue("@tendangnhap", ten);
                    command.Parameters.AddWithValue("@mahang", mahang);
                    SqlDataReader reader = command.ExecuteReader();

                    if (reader.Read())
                    {
                        reader.Close();
                        command.CommandText = "UPDATE donhang SET soluong = soluong + @soluong WHERE tendangnhap = @tendangnhap AND mahang = @mahang";
                        command.Parameters.Clear();
                        command.Parameters.AddWithValue("@tendangnhap", ten);
                        command.Parameters.AddWithValue("@mahang", mahang);
                        command.Parameters.AddWithValue("@soluong", sl);
                    }
                    else
                    {
                        reader.Close();
                        command.CommandText = "INSERT INTO donhang (tendangnhap, mahang, soluong) VALUES (@tendangnhap, @mahang, @soluong)";
                        command.Parameters.Clear();
                        command.Parameters.AddWithValue("@tendangnhap", ten);
                        command.Parameters.AddWithValue("@mahang", mahang);
                        command.Parameters.AddWithValue("@soluong", sl);
                    }

                    try
                    {
                        command.ExecuteNonQuery();
                        Response.Write("<script>alert('Product added to cart successfully.');</script>");
                    }
                    catch (SqlException ex)
                    {
                        Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                    }
                }
            }
        }
    }
}
