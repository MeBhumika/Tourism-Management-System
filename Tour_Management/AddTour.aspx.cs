using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Tour_Management
{
    public partial class AddTour : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Register_Click(object sender, EventArgs e)
        {
            // 1. Validate Days & Price
            if (!int.TryParse(days.Text.Trim(), out int tourDays) || tourDays <= 0)
            {
                Response.Write("<script>alert('Duration (Days) must be greater than 0.');</script>");
                return;
            }

            if (!int.TryParse(price.Text.Trim(), out int tourPrice) || tourPrice <= 0)
            {
                Response.Write("<script>alert('Price must be greater than 0.');</script>");
                return;
            }

            // 2. Safe Image Upload with Default Fallback & Extension Check
            string fileName = "tajmahal.jpg";
            if (FileUpload1.HasFile)
            {
                string ext = Path.GetExtension(FileUpload1.FileName).ToLower();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp")
                {
                    Response.Write("<script>alert('Only .jpg, .jpeg, .png, or .webp images are allowed.');</script>");
                    return;
                }

                string folderPath = Server.MapPath("~/Tour_pics/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                fileName = Path.GetFileName(FileUpload1.FileName);
                FileUpload1.SaveAs(Path.Combine(folderPath, fileName));
            }

            // 3. Insert into Tour Table
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
            {
                conn.Open();
                string insertQuery = "INSERT INTO Tour(TOUR_NAME, PLACE, DAYS, PRICE, LOCATIONS, TOUR_INFO, pic) VALUES(@TOUR_NAME, @PLACE, @DAYS, @PRICE, @LOCATIONS, @TOUR_INFO, @pic)";
                SqlCommand com = new SqlCommand(insertQuery, conn);

                com.Parameters.AddWithValue("@TOUR_NAME", tour_name.Text.Trim());
                com.Parameters.AddWithValue("@PLACE", place.Text.Trim());
                com.Parameters.AddWithValue("@DAYS", tourDays);
                com.Parameters.AddWithValue("@PRICE", tourPrice);
                com.Parameters.AddWithValue("@LOCATIONS", locations.Text.Trim());
                com.Parameters.AddWithValue("@TOUR_INFO", tour_info.Text.Trim());
                com.Parameters.AddWithValue("@pic", fileName);

                com.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Tour Package Added Successfully!'); window.location='TourCrud.aspx';</script>");
        }
    }
}
