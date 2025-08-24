using System;
using System.Configuration;
using System.Data.SqlClient;

namespace LearnXAcademy.Pages.Student
{
    public partial class MyCourses : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourses();
            }
        }

        private void LoadCourses()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT id, title, description, instructor, Duration FROM courses";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        rptMyCourses.DataSource = reader;
                        rptMyCourses.DataBind();
                    }
                }
            }
        }

        protected void btnViewCourse_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            int courseId = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("~/Pages/Student/ViewCourse.aspx?courseId=" + courseId);
        }
    }
}
