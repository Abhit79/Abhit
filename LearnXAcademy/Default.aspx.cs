using System;
using System.Web;

namespace LearnXAcademy
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Example pseudo-login check:
            var userRole = Session["UserRole"] as string;

            if (string.IsNullOrEmpty(userRole))
            {
                // Not logged in, redirect to Home
                Response.Redirect("~/Pages/Public/Home.aspx");
            }
            else if (userRole == "Student")
            {
                Response.Redirect("~/Pages/Student/Dashboard.aspx");
            }
            else if (userRole == "Admin")
            {
                Response.Redirect("~/Pages/Admin/AdminDashboard.aspx");
            }
            else
            {
                Response.Redirect("~/Pages/Public/Home.aspx");
            }
        }
    }
}
