using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Tour_Management
{
    public partial class AdminProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
                {
                    conn.Open();
                    lblUsers.Text = new SqlCommand("SELECT COUNT(*) FROM UserInfo", conn).ExecuteScalar().ToString();
                    lblTours.Text = new SqlCommand("SELECT COUNT(*) FROM Tour", conn).ExecuteScalar().ToString();
                    lblBookings.Text = new SqlCommand("SELECT COUNT(*) FROM booking", conn).ExecuteScalar().ToString();
                }
            }
        }
    }
}
