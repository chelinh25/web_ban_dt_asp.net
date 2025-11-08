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
    public partial class sanpham : System.Web.UI.Page
    {
        xuly kn = new xuly();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) return;
            string q;

            if (Context.Items["ml"] == null)
            {
                q = "select * from mathang";

            }
            else
            {
                string maloai = Context.Items["ml"].ToString();
                q = "select * from mathang where MaLoai = '" + maloai + "'";

                try
                {
                    string q2 = "select * from loaihang where maloai='" + maloai + "'";
                    this.DataList2.DataSource = kn.getdata(q2);
                    this.DataList2.DataBind();

                    string q3 = "select * from mathang where maloai='" + maloai + "'";
                    this.DataList3.DataSource = kn.getdata(q3);
                    this.DataList3.DataBind();
                }
                catch (SqlException ex)
                {
                    Response.Write(ex.Message);
                }
            }
            


        }
        protected void LinkButton_Click(object sender, EventArgs e)
        {
            string mahang = ((Button)sender).CommandArgument;
            Context.Items["mh"] = mahang;
            Server.Transfer("chitietsp.aspx");
        }
    }
}