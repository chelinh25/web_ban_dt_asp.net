using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;

namespace Phone
{
    public class xuly
    {
        SqlConnection con;
        public void connect()
        {
            con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=F:\KyThuatThuog mai\Phone\Phone\App_Data\Database.mdf;Integrated Security=True");
            con.Open();
        }

        public void closeConnect()
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        //tao ha lay du lieu co kieu du lie datatable
        public DataTable getdata(string sql)
        {
            DataTable dt = new DataTable();
            try
            {
                connect();
                SqlDataAdapter da = new SqlDataAdapter(sql, con);
                da.Fill(dt);

            }
            catch { dt = null; }
            finally {
                closeConnect();
            }
            return dt;
        }
        public int kn(string sql)
        {
            int kq = 0;
            try
            {
                connect();
                SqlCommand cmd = new SqlCommand(sql, con);
                kq = cmd.ExecuteNonQuery();
            }
            catch
            {
                kq = 0;
            }
            finally
            {
                closeConnect();
            }
            return kq;
        }

    }
}