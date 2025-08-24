using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace LearnXAcademy.Pages.Student
{
    public partial class Enrollment : Page
    {
        // Replace with your actual connection string name
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourses();
            }
        }

        private void LoadCourses()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT id, title FROM courses ORDER BY title";
                SqlCommand cmd = new SqlCommand(query, conn);

                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    ddlCourses.DataSource = reader;
                    ddlCourses.DataTextField = "title";
                    ddlCourses.DataValueField = "id";
                    ddlCourses.DataBind();

                    ddlCourses.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Course --", "0"));
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error loading courses: " + ex.Message;
                }
            }
        }

        protected void btnEnroll_Click(object sender, EventArgs e)
        {
            int courseId;
            if (!int.TryParse(ddlCourses.SelectedValue, out courseId) || courseId == 0)
            {
                lblMessage.Text = "Please select a valid course.";
                return;
            }

            // Assuming you have user ID from logged-in session
            int userId = GetLoggedInUserId();
            if (userId == 0)
            {
                lblMessage.Text = "You must be logged in to enroll.";
                return;
            }

            // Check if user already enrolled
            if (IsAlreadyEnrolled(userId, courseId))
            {
                lblMessage.Text = "You are already enrolled in this course.";
                return;
            }

            // Insert enrollment
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string insertQuery = "INSERT INTO enrollments (user_id, course_id) VALUES (@UserId, @CourseId)";
                SqlCommand cmd = new SqlCommand(insertQuery, conn);
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@CourseId", courseId);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Text = "Enrollment successful!";
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Enrollment failed: " + ex.Message;
                }
            }
        }

        private bool IsAlreadyEnrolled(int userId, int courseId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT COUNT(*) FROM enrollments WHERE user_id = @UserId AND course_id = @CourseId";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@CourseId", courseId);

                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error checking enrollment: " + ex.Message;
                return false;
            }
        }


        private int GetLoggedInUserId()
        {
            // This depends on your authentication system.
            // Example if using Session["UserId"]:
            if (Session["UserId"] != null)
                return Convert.ToInt32(Session["UserId"]);

            return 0;
        }
    }
}
