using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tour_Management
{
    public partial class allbooking : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBookings();
            }
        }

        private void BindBookings(string keyword = "")
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT TOUR_ID, TOUR_NAME, PLACE, FirstName, Email FROM booking";
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    query += " WHERE TOUR_NAME LIKE @kw OR FirstName LIKE @kw OR PLACE LIKE @kw OR Email LIKE @kw";
                    cmd.Parameters.AddWithValue("@kw", "%" + keyword.Trim() + "%");
                }

                query += " ORDER BY TOUR_ID DESC";
                cmd.CommandText = query;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
                lblTotalCount.Text = dt.Rows.Count.ToString();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindBookings(txtSearch.Text);
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            BindBookings();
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

            BindBookings(txtSearch.Text);
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT TOUR_ID AS BookingID, TOUR_NAME AS TourPackage, PLACE AS DepartureCity, FirstName AS CustomerName, Email AS Mobile FROM booking ORDER BY TOUR_ID DESC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                StringBuilder sb = new StringBuilder();
                sb.AppendLine("Booking ID,Tour Package,Departure City,Customer Name,Mobile");

                foreach (DataRow row in dt.Rows)
                {
                    sb.AppendLine($"{row["BookingID"]},\"{row["TourPackage"]}\",\"{row["DepartureCity"]}\",\"{row["CustomerName"]}\",\"{row["Mobile"]}\"");
                }

                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=CustomerBookingsReport.csv");
                Response.Charset = "";
                Response.ContentType = "application/text";
                Response.Output.Write(sb.ToString());
                Response.Flush();
                Response.End();
            }
        }
    }
}
