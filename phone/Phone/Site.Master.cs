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
    public partial class Site : System.Web.UI.MasterPage
    {
        //string db = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True";
        xuly kn = new xuly();
        protected void Page_Load(object sender, EventArgs e)
        {
            string us = Request.QueryString["User"];
            Response.Redirect("giohang.aspx?Use=" + us);
            if (us == null)
            {
                HyperLink1.Text = "Login";
            }
            else { 
                HyperLink1.Text = us;
                string cssStyle = "background-color: transparent;color: white;border: none;padding: 10px 20px;text-decoration: none;font-size: 16px;cursor: pointer;";
                HyperLink1.CssClass = cssStyle;
            }

            if (Page.IsPostBack) return;
            try
            {
                string q = "select * from loaihang";

                this.DataList1.DataSource = kn.getdata(q);
                this.DataList1.DataBind();

            }
            catch (SqlException ex)
            {
                Response.Write(ex.Message);
            }
        }
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            string maloai = ((LinkButton)sender).CommandArgument;
            Context.Items["ml"] = maloai;
            Server.Transfer("sanpham.aspx");
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            Server.Transfer("giohang.aspx");
            string us = Request.QueryString["User"];
            Response.Redirect("giohang.aspx?Use=" + us);

        }
    }
}