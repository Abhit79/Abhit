using System;
using System.Web.UI;

namespace LearnXAcademy.Pages.Public
{
    public partial class CourseDetails : Page
    {
        // Course details as properties
        public string CourseTitle { get; private set; }
        public string CourseDescription { get; private set; }
        public string DifficultyLevel { get; private set; }
        public string Category { get; private set; }
        public string InstructorName { get; private set; }
        public string InstructorTitle { get; private set; }
        public string InstructorImageUrl { get; private set; }
        public int DurationWeeks { get; private set; }
        public int NumberOfLessons { get; private set; }
        public int StudentCount { get; private set; }
        public double Rating { get; private set; }
        public decimal Price { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set course info (this would normally come from a database)
                CourseTitle = "Introduction to Web Development";
                CourseDescription = "Learn the fundamentals of web development including HTML, CSS, and JavaScript. Perfect for beginners who want to start their journey in web development.";
                DifficultyLevel = "Beginner";
                Category = "Web Development";
                InstructorName = "John Smith";
                InstructorTitle = "Senior Web Development Expert";
                InstructorImageUrl = "https://randomuser.me/api/portraits/men/75.jpg";
                DurationWeeks = 8;
                NumberOfLessons = 5;
                StudentCount = 1251;
                Rating = 4.8;
                Price = 299m;
            }
        }
    }
}
