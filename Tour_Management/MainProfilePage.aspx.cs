using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Tour_Management
{
    public partial class MainProfilePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserName"] != null)
                {
                    Label1.Text = "Welcome back, " + Session["UserName"].ToString() + "!";
                }
                else
                {
                    Label1.Text = "Welcome to Your Traveler Portal!";
                }

                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
                {
                    conn.Open();
                    lblAvailableTours.Text = new SqlCommand("SELECT COUNT(*) FROM Tour", conn).ExecuteScalar().ToString();
                    lblTotalBookings.Text = new SqlCommand("SELECT COUNT(*) FROM booking", conn).ExecuteScalar().ToString();
                }
            }
        }
    }
}
