using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

namespace LearnXAcademy.Pages.Student
{
    public partial class ViewCourse : System.Web.UI.Page
    {
        // To store questions in-memory for this example
        private List<string> questions = new List<string>();
        private int currentQuestionIndex = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string courseIdStr = Request.QueryString["courseId"];
                if (int.TryParse(courseIdStr, out int courseId))
                {
                    LoadCourse(courseId);
                    LoadQuestions(courseId);
                    // Save questions list in ViewState for postbacks
                    ViewState["Questions"] = questions;
                    ViewState["CurrentQuestionIndex"] = 0;
                }
                else
                {
                    Response.Redirect("~/Pages/Student/MyCourses.aspx");
                }
            }
            else
            {
                // Retrieve questions and current index from ViewState on postback
                if (ViewState["Questions"] != null)
                    questions = (List<string>)ViewState["Questions"];
                if (ViewState["CurrentQuestionIndex"] != null)
                    currentQuestionIndex = (int)ViewState["CurrentQuestionIndex"];
            }
        }

        private void LoadCourse(int courseId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT title, description, instructor, Duration, DocumentationPath FROM courses WHERE id = @id";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", courseId);
                conn.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblCourseTitle.Text = reader["title"].ToString();
                        lblCourseDescription.Text = reader["description"].ToString();
                        lblCourseContents.Text = "This course covers HTML basics including tags, attributes, and page structure."; // Or from DB
                        lblDuration.Text = "Duration: " + reader["Duration"].ToString();

                        string docPath = reader["DocumentationPath"] as string;
                        if (!string.IsNullOrEmpty(docPath))
                        {
                            lnkDocumentation.NavigateUrl = docPath;
                            lnkDocumentation.Visible = true;
                        }
                        else
                        {
                            lnkDocumentation.Visible = false;
                        }
                    }
                    else
                    {
                        Response.Redirect("~/Pages/Student/MyCourses.aspx");
                    }
                }
            }
        }

        private void LoadQuestions(int courseId)
        {
            // For demo, hardcode 3 questions; replace with DB retrieval as needed
            questions.Clear();

            // Example questions - you can fetch real ones from your CourseQuestions table
            questions.Add("What does HTML stand for?");
            questions.Add("Name one semantic HTML5 element.");
            questions.Add("Which tag is used to create a hyperlink?");
        }

        protected void btnTakeQuiz_Click(object sender, EventArgs e)
        {
            // Hide course details, show first question panel
            pnlCourseDetails.Visible = false;
            pnlQuestion.Visible = true;
            currentQuestionIndex = 0;

            ShowCurrentQuestion();

            // Save current state
            ViewState["CurrentQuestionIndex"] = currentQuestionIndex;
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            // You can add answer validation here if you want.

            currentQuestionIndex++;
            if (currentQuestionIndex < questions.Count)
            {
                ShowCurrentQuestion();
                ViewState["CurrentQuestionIndex"] = currentQuestionIndex;
                txtAnswer.Text = ""; // Clear answer box for next question
            }
            else
            {
                // Quiz finished, redirect to certificate page
                Response.Redirect("~/Pages/Student/Certificate.aspx");
            }
        }

        private void ShowCurrentQuestion()
        {
            if (currentQuestionIndex < questions.Count)
            {
                lblQuestion.Text = $"Question {currentQuestionIndex + 1}: {questions[currentQuestionIndex]}";
            }
        }
    }
}
