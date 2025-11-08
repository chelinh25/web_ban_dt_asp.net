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
    public partial class index : System.Web.UI.Page
    {
        string db = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) return;

            string q;
            if (Context.Items["ml"] == null)
                q = "select * from mathang";
            else
            {
                string maloai = Context.Items["ml"].ToString();
                q = "select * from mathang where maloai='" + maloai + "'";
            }

            try
            {
                SqlDataAdapter da = new SqlDataAdapter(q, db);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count == 0)
                {
                    // Không có sản phẩm
                    lblNoProducts.Visible = true;
                    DataList3.Visible = false;
                }
                else
                {
                    // Có sản phẩm
                    lblNoProducts.Visible = false;
                    DataList3.Visible = true;
                    this.DataList3.DataSource = dt;
                    this.DataList3.DataBind();
                }


            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }

        protected void LinkButton_Click(object sender, EventArgs e)
        {
            string mahang = ((Button)sender).CommandArgument;
            Context.Items["mh"] = mahang;
            Server.Transfer("sanpham.aspx");
        }
    }
}
