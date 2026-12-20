using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace Tour_Management
{
    public partial class SignUpForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Register_Click(object sender, EventArgs e)
        {
            // 1. Validate Password Match & Minimum Length
            if (password1.Text.Trim() != password2.Text.Trim())
            {
                Response.Write("<script>alert('Passwords do not match!');</script>");
                return;
            }
            if (password1.Text.Trim().Length < 5)
            {
                Response.Write("<script>alert('Password must be at least 5 characters long.');</script>");
                return;
            }

            // 2. Validate Email Format
            if (!Regex.IsMatch(email.Text.Trim(), @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                Response.Write("<script>alert('Please enter a valid email address.');</script>");
                return;
            }

            // 3. Validate Date of Birth (Must be in the past)
            if (DateTime.TryParse(dob.Text, out DateTime parsedDob) && parsedDob >= DateTime.Today)
            {
                Response.Write("<script>alert('Date of Birth must be in the past.');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString))
            {
                conn.Open();

                // 4. Prevent Duplicate Email Primary Key Crash
                SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM UserInfo WHERE Email = @Email", conn);
                checkCmd.Parameters.AddWithValue("@Email", email.Text.Trim());
                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    Response.Write("<script>alert('This email is already registered! Please log in.');</script>");
                    return;
                }

                string insertQuery = "INSERT INTO UserInfo(Email,FirstName,LastName,Gender,Password,dob,Street,City,State) VALUES(@Email,@FirstName,@LastName,@Gender,@Password,@dob,@Street,@City,@State)";
                SqlCommand com = new SqlCommand(insertQuery, conn);
                com.Parameters.AddWithValue("@Email", email.Text.Trim());
                com.Parameters.AddWithValue("@FirstName", fname.Text.Trim());
                com.Parameters.AddWithValue("@LastName", lname.Text.Trim());
                com.Parameters.AddWithValue("@Gender", gender.SelectedValue);
                com.Parameters.AddWithValue("@Password", password1.Text.Trim());
                com.Parameters.AddWithValue("@dob", dob.Text.Trim());
                com.Parameters.AddWithValue("@Street", street.Text.Trim());
                com.Parameters.AddWithValue("@City", city.Text.Trim());
                com.Parameters.AddWithValue("@State", state.Text.Trim());

                com.ExecuteNonQuery();
            }

            Response.Write("<script>alert('Registration Successful! Please log in.'); window.location='userlogin.aspx';</script>");
        }
    }
}
