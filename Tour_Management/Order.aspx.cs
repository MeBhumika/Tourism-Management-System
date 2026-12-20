using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace Tour_Management
{
    public partial class Order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["tour"] != null)
                {
                    tour_name.Text = Request.QueryString["tour"];
                    tour_name.ReadOnly = true;
                }
                if (Session["UserName"] != null)
                {
                    name.Text = Session["UserName"].ToString();
                }
                CalculateTotal();
            }
        }

        protected void txtPersons_TextChanged(object sender, EventArgs e)
        {
            CalculateTotal();
        }

        private void CalculateTotal()
        {
            int unitPrice = 0;
            if (Request.QueryString["price"] != null)
            {
                int.TryParse(Request.QueryString["price"], out unitPrice);
            }
            else if (!string.IsNullOrWhiteSpace(tour_name.Text))
            {
                using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("SELECT TOP 1 PRICE FROM Tour WHERE TOUR_NAME = @name", conn);
                    cmd.Parameters.AddWithValue("@name", tour_name.Text.Trim());
                    object res = cmd.ExecuteScalar();
                    if (res != null) int.TryParse(res.ToString(), out unitPrice);
                }
            }

            if (!int.TryParse(txtPersons.Text, out int persons) || persons < 1)
            {
                persons = 1;
                txtPersons.Text = "1";
            }

            lblTotal.Text = (unitPrice * persons).ToString("N0");
        }

        protected void btn_click(object sender, EventArgs e)
        {
            // 1. Validate 10-Digit Mobile Number
            if (!Regex.IsMatch(number.Text.Trim(), @"^[6-9]\d{9}$"))
            {
                Response.Write("<script>alert('Please enter a valid 10-digit mobile number.');</script>");
                return;
            }

            // 2. Validate Travelers Count
            if (!int.TryParse(txtPersons.Text, out int persons) || persons < 1 || persons > 20)
            {
                Response.Write("<script>alert('Number of travelers must be between 1 and 20.');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
            {
                conn.Open();
                string insertQuery = "INSERT INTO booking (TOUR_NAME, PLACE, Email, FirstName) VALUES (@TOUR_NAME, @PLACE, @Email, @FirstName)";
                SqlCommand com = new SqlCommand(insertQuery, conn);
                com.Parameters.AddWithValue("@TOUR_NAME", tour_name.Text.Trim() + " (" + persons + " Pax)");
                com.Parameters.AddWithValue("@PLACE", city.Text.Trim());
                com.Parameters.AddWithValue("@Email", number.Text.Trim());
                com.Parameters.AddWithValue("@FirstName", name.Text.Trim());

                com.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Booking Confirmed! Total Payable: ₹" + lblTotal.Text + "'); window.location='mybooking.aspx';</script>");
        }
    }
}
