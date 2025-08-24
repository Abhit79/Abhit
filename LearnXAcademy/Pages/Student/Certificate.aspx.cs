using System;
using System.Web.UI;

namespace LearnXAcademy.Pages.Student
{
    public partial class Certificate : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // For demo purposes - ideally fetch this from session or query parameters
                lblStudentName.Text = "John Doe";
                lblCourseTitle.Text = "Introduction to C#";
                lblInstructor.Text = "Jane Smith";
                lblCompletionDate.Text = DateTime.Now.ToString("MMMM dd, yyyy");
            }
        }

        protected void btnDownloadCertificate_Click(object sender, EventArgs e)
        {
            // You could generate a PDF using libraries like iTextSharp or Rotativa
            Response.ContentType = "application/pdf";
            Response.AppendHeader("Content-Disposition", "attachment; filename=Certificate.pdf");
            Response.Write("PDF generation logic goes here.");
            Response.End();
        }
    }
}
