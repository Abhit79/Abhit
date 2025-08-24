using System;

namespace LearnXAcademy.Models
{
    public class Course
    {
        public int Id { get; set; }                   // maps to `id` column
        public string Title { get; set; }             // maps to `title`
        public string Description { get; set; }       // maps to `description`
        public string Instructor { get; set; }        // maps to `instructor`
        public string ImageUrl { get; set; }          // maps to `image_url`
        public DateTime CreatedAt { get; set; }       // maps to `created_at`

        // Optional: can be populated later
        public int Progress { get; set; }
        public bool IsCompleted { get; set; }
    }
}
