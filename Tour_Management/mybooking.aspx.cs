using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tour_Management
{
    public partial class mybooking : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMyBookings();
            }
        }

        private void BindMyBookings()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT TOUR_ID, TOUR_NAME, PLACE, FirstName, Email FROM booking";
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                // Filter by logged-in traveler's name if available, otherwise show all
                if (Session["UserName"] != null && !string.IsNullOrWhiteSpace(Session["UserName"].ToString()))
                {
                    query += " WHERE FirstName = @UserName";
                    cmd.Parameters.AddWithValue("@UserName", Session["UserName"].ToString());
                }

                query += " ORDER BY TOUR_ID DESC";
                cmd.CommandText = query;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
                lblBookingCount.Text = dt.Rows.Count.ToString();
            }
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int bookingId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM booking WHERE TOUR_ID = @id", conn);
                cmd.Parameters.AddWithValue("@id", bookingId);
                cmd.ExecuteNonQuery();
            }

            BindMyBookings();
        }
    }
}
