using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;

namespace LearnXAcademy.Pages.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardCounts();
            }
        }

        private void LoadDashboardCounts()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // ✅ Total Registered Users
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM users", conn))
                {
                    lblTotalUsers.Text = cmd.ExecuteScalar().ToString();
                }

                // ✅ Total Admins (case-sensitive safe)
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM users WHERE role COLLATE SQL_Latin1_General_CP1_CI_AS = 'admin'", conn))
                {
                    lblTotalAdmins.Text = cmd.ExecuteScalar().ToString();
                }

                // ✅ Total Courses
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM courses", conn))
                {
                    lblTotalCourses.Text = cmd.ExecuteScalar().ToString();
                }

                // ✅ Total Instructors (case-sensitive safe)
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM users WHERE role COLLATE SQL_Latin1_General_CP1_CI_AS = 'Instructor'", conn))
                {
                    lblTotalInstructors.Text = cmd.ExecuteScalar().ToString();
                }
            }
        }
    }
}
