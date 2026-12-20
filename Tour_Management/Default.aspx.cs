using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Tour_Management
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLandingPageData();
            }
        }

        private void LoadLandingPageData()
        {
            string connStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. Live Database Counters
                lblTourCount.Text = new SqlCommand("SELECT COUNT(*) FROM Tour", conn).ExecuteScalar().ToString();
                lblUserCount.Text = new SqlCommand("SELECT COUNT(*) FROM UserInfo", conn).ExecuteScalar().ToString();
                lblBookingCount.Text = new SqlCommand("SELECT COUNT(*) FROM booking", conn).ExecuteScalar().ToString();

                // 2. Load Top 3 Featured Tour Cards
                SqlDataAdapter da = new SqlDataAdapter("SELECT TOP 3 TOUR_ID, TOUR_NAME, PLACE, DAYS, PRICE, TOUR_INFO, pic FROM Tour ORDER BY TOUR_ID ASC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptFeaturedTours.DataSource = dt;
                rptFeaturedTours.DataBind();
            }
        }
    }
}
