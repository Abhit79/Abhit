using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

namespace LearnXAcademy.Models
{
    public class CourseRepository
    {
        private static string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        // ✅ Get all courses
        public static List<Course> GetAllCourses()
        {
            List<Course> courses = new List<Course>();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Courses";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    courses.Add(new Course
                    {
                        Id = Convert.ToInt32(dr["id"]),
                        Title = dr["title"].ToString(),
                        Description = dr["description"].ToString(),
                        Instructor = dr["instructor"].ToString(),
                        ImageUrl = dr["image_url"].ToString(),
                        CreatedAt = Convert.ToDateTime(dr["created_at"]),
                        Progress = 0,
                        IsCompleted = false
                    });
                }
            }

            return courses;
        }

        // ✅ Get all questions by courseId
        public static List<CourseQuestion> GetQuestionsByCourse(int courseId)
        {
            List<CourseQuestion> questions = new List<CourseQuestion>();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM CourseQuestions WHERE CourseId = @CourseId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CourseId", courseId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    questions.Add(new CourseQuestion
                    {
                        Id = Convert.ToInt32(dr["Id"]),
                        CourseId = Convert.ToInt32(dr["CourseId"]),
                        QuestionText = dr["QuestionText"].ToString(),
                        OptionA = dr["OptionA"].ToString(),
                        OptionB = dr["OptionB"].ToString(),
                        OptionC = dr["OptionC"].ToString(),
                        OptionD = dr["OptionD"].ToString(),
                        CorrectOption = dr["CorrectOption"].ToString()
                    });
                }
            }

            return questions;
        }
    }
}
