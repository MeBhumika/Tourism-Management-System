using System;
using System.Web.UI;

namespace Tour_Management
{
    public partial class AdminLogin2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (name.Text.Trim() == "admin@gmail.com" && password.Text.Trim() == "admin")
            {
                Session["Admin"] = "true";
                Response.Redirect("AdminProfile.aspx");
            }
            else
            {
                Response.Write("<script>alert('Invalid Admin Email or Password!');</script>");
            }
        }
    }
}
