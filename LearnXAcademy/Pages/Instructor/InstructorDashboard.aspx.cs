using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnXAcademy.Pages.Instructor
{
    public partial class InstructorDashboard1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCourses();
                lblFormTitle.Text = "Add New Course";
                btnCancel.Visible = false;
            }
        }

        private void BindCourses()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT id, title, instructor, duration FROM courses";

                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    gvCourses.DataSource = reader;
                    gvCourses.DataBind();
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;
            string title = txtTitle.Text.Trim();
            string description = txtDescription.Text.Trim();
            string instructor = txtInstructor.Text.Trim();
            string duration = txtDuration.Text.Trim();
            string docFileName = null;
            string docVirtualPath = null;

            try
            {
                // Handle file upload if any
                if (fileUploadDoc.HasFile)
                {
                    string ext = Path.GetExtension(fileUploadDoc.FileName).ToLower();
                    if (ext != ".pdf" && ext != ".docx")
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Text = "Only PDF or DOCX files are allowed.";
                        return;
                    }

                    docFileName = Guid.NewGuid() + ext;
                    string savePath = Server.MapPath("~/CourseDocs/" + docFileName);
                    fileUploadDoc.SaveAs(savePath);
                    docVirtualPath = "~/CourseDocs/" + docFileName;
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    if (!string.IsNullOrEmpty(hfCourseID.Value))
                    {
                        // Update existing course
                        int courseId = int.Parse(hfCourseID.Value);

                        string updateQuery = @"UPDATE courses SET 
                            title = @title, 
                            description = @description, 
                            instructor = @instructor, 
                            duration = @duration";

                        if (docVirtualPath != null)
                        {
                            updateQuery += ", DocumentationPath = @DocumentationPath";
                        }

                        updateQuery += " WHERE id = @id";

                        using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@title", title);
                            cmd.Parameters.AddWithValue("@description", description);
                            cmd.Parameters.AddWithValue("@instructor", instructor);
                            cmd.Parameters.AddWithValue("@duration", duration);
                            if (docVirtualPath != null)
                            {
                                cmd.Parameters.AddWithValue("@DocumentationPath", docVirtualPath);
                            }
                            cmd.Parameters.AddWithValue("@id", courseId);

                            cmd.ExecuteNonQuery();
                        }

                        lblMessage.Text = "Course updated successfully!";
                        lblMessage.ForeColor = System.Drawing.Color.Green;

                        // ✅ Exit edit mode before reloading the GridView
                        gvCourses.EditIndex = -1;
                        ClearForm();
                        BindCourses();
                    }

                    else
                    {
                        // Insert new course
                        string insertQuery = @"INSERT INTO courses 
                                        (title, description, instructor, duration, DocumentationPath)
                                        VALUES (@title, @description, @instructor, @duration, @DocumentationPath)";

                        using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@title", title);
                            cmd.Parameters.AddWithValue("@description", description);
                            cmd.Parameters.AddWithValue("@instructor", instructor);
                            cmd.Parameters.AddWithValue("@duration", duration);
                            cmd.Parameters.AddWithValue("@DocumentationPath", (object)docVirtualPath ?? DBNull.Value);

                            cmd.ExecuteNonQuery();
                        }

                        lblMessage.Text = "Course added successfully!";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                }

                ClearForm();
                BindCourses();
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

        protected void gvCourses_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int courseId = Convert.ToInt32(gvCourses.DataKeys[e.RowIndex].Value);
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string filePath = null;

                    string selectQuery = "SELECT DocumentationPath FROM courses WHERE id = @id";
                    using (SqlCommand cmd = new SqlCommand(selectQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", courseId);
                        conn.Open();
                        object result = cmd.ExecuteScalar();
                        conn.Close();

                        if (result != DBNull.Value && result != null)
                            filePath = Server.MapPath(result.ToString());
                    }

                    string deleteQuery = "DELETE FROM courses WHERE id = @id";
                    using (SqlCommand cmd = new SqlCommand(deleteQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", courseId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }

                    if (!string.IsNullOrEmpty(filePath) && File.Exists(filePath))
                    {
                        File.Delete(filePath);
                    }

                    lblMessage.Text = "Course deleted successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                }

                BindCourses();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Delete error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void gvCourses_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            int id = Convert.ToInt32(gvCourses.DataKeys[e.NewEditIndex].Value);
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM courses WHERE id = @id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        hfCourseID.Value = id.ToString();
                        txtTitle.Text = reader["title"].ToString();
                        txtDescription.Text = reader["description"].ToString();
                        txtInstructor.Text = reader["instructor"].ToString();
                        txtDuration.Text = reader["duration"].ToString();
                        lblFormTitle.Text = "Edit Course";
                        btnSubmit.Text = "Update Course";
                        btnCancel.Visible = true;
                    }
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtInstructor.Text = "";
            txtDuration.Text = "";
            hfCourseID.Value = "";
            lblFormTitle.Text = "Add New Course";
            btnSubmit.Text = "Add Course";
            btnCancel.Visible = false;
        }
    
}
}