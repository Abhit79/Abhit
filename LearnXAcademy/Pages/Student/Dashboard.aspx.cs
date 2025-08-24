using System;
using System.Web.UI;

namespace LearnXAcademy.Pages.Student
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserId"] == null || Session["Role"].ToString() != "Student")
                {
                    Response.Redirect("~/Pages/Account/Login.aspx");
                    return;
                }

                lblStudentName.Text = Session["Username"].ToString();

                // Enrollment loading removed
                // LoadEnrolledCourses();
            }
        }

        // Removed LoadEnrolledCourses method entirely

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("~/Pages/Account/Login.aspx");
        }
    }
}
