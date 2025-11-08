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
    public partial class addqlsp : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = "insert into mathang values('" + TextBox1.Text.ToString() + "','" + TextBox2.Text.ToString() + "','" + TextBox3.Text.ToString() + "','" + TextBox4.Text.ToString() + "','" + TextBox5.Text.ToString() + "','" + TextBox6.Text.ToString() + "')";

            SqlConnection con = new SqlConnection(KetNoi.db);
            {
                con.Open();

                SqlCommand cm = new SqlCommand(query, con);
                cm.ExecuteNonQuery();
                con.Close();
            }
            this.Label1.Text = "Them moi thanh cong";
            Response.Redirect("~/admin.aspx");
        }
    }
}