using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Tour_Management
{
    public partial class DisplayTours : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTours();
            }
        }

        private void LoadTours()
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
            {
                string query = "SELECT TOUR_ID, TOUR_NAME, PLACE, DAYS, PRICE, LOCATIONS, TOUR_INFO, pic FROM Tour WHERE 1=1";
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                {
                    query += " AND (TOUR_NAME LIKE @kw OR PLACE LIKE @kw OR LOCATIONS LIKE @kw)";
                    cmd.Parameters.AddWithValue("@kw", "%" + txtSearch.Text.Trim() + "%");
                }

                if (!string.IsNullOrWhiteSpace(txtMaxPrice.Text) && int.TryParse(txtMaxPrice.Text, out int priceLimit))
                {
                    query += " AND PRICE <= @maxPrice";
                    cmd.Parameters.AddWithValue("@maxPrice", priceLimit);
                }

                string sortOrder = ddlSort.SelectedValue;
                if (sortOrder != "PRICE ASC" && sortOrder != "PRICE DESC" && sortOrder != "DAYS ASC")
                {
                    sortOrder = "TOUR_ID ASC";
                }
                query += " ORDER BY " + sortOrder;

                cmd.CommandText = query;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
                lblCount.Text = dt.Rows.Count.ToString();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadTours();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            txtMaxPrice.Text = "";
            ddlSort.SelectedIndex = 0;
            LoadTours();
        }
    }
}
