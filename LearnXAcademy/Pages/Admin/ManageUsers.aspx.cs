using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace LearnXAcademy.Pages.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
                btnCancel.Visible = false;
            }
        }

        private void LoadUsers()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT id, username, email, role FROM users";
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                gvUsers.DataSource = cmd.ExecuteReader();
                gvUsers.DataBind();
            }
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            string username = txtUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = ddlRole.SelectedValue;

            // Validation for new users or password changes
            if (string.IsNullOrEmpty(hfUserId.Value) || !string.IsNullOrWhiteSpace(password))
            {
                if (password.Length < 6)
                {
                    lblUserMessage.Text = "❌ Password must be at least 6 characters long.";
                    lblUserMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            // Check username/email uniqueness
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string checkQuery = "SELECT COUNT(*) FROM users WHERE (username = @username OR email = @email) AND id <> @id";
                SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
                checkCmd.Parameters.AddWithValue("@username", username);
                checkCmd.Parameters.AddWithValue("@email", email);
                checkCmd.Parameters.AddWithValue("@id", string.IsNullOrEmpty(hfUserId.Value) ? 0 : Convert.ToInt32(hfUserId.Value));

                int exists = (int)checkCmd.ExecuteScalar();
                if (exists > 0)
                {
                    lblUserMessage.Text = "❌ Username or email already exists.";
                    lblUserMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    if (!string.IsNullOrEmpty(hfUserId.Value))
                    {
                        // Update - only hash & update password if provided
                        string updateQuery;
                        SqlCommand cmd;

                        if (!string.IsNullOrWhiteSpace(password))
                        {
                            string hashedPassword = ComputeSha256Hash(password);
                            updateQuery = @"UPDATE users 
                                            SET username = @username, email = @email, password = @password, role = @role 
                                            WHERE id = @id";
                            cmd = new SqlCommand(updateQuery, conn);
                            cmd.Parameters.AddWithValue("@password", hashedPassword);
                        }
                        else
                        {
                            updateQuery = @"UPDATE users 
                                            SET username = @username, email = @email, role = @role 
                                            WHERE id = @id";
                            cmd = new SqlCommand(updateQuery, conn);
                        }

                        cmd.Parameters.AddWithValue("@username", username);
                        cmd.Parameters.AddWithValue("@email", email);
                        cmd.Parameters.AddWithValue("@role", role);
                        cmd.Parameters.AddWithValue("@id", hfUserId.Value);
                        cmd.ExecuteNonQuery();

                        lblUserMessage.Text = "✅ User updated successfully!";
                        lblUserMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        // Insert - always hash
                        string hashedPassword = ComputeSha256Hash(password);
                        string insertQuery = @"INSERT INTO users (username, email, password, role) 
                                               VALUES (@username, @email, @password, @role)";
                        SqlCommand cmd = new SqlCommand(insertQuery, conn);
                        cmd.Parameters.AddWithValue("@username", username);
                        cmd.Parameters.AddWithValue("@email", email);
                        cmd.Parameters.AddWithValue("@password", hashedPassword);
                        cmd.Parameters.AddWithValue("@role", role);
                        cmd.ExecuteNonQuery();

                        lblUserMessage.Text = "✅ User added successfully!";
                        lblUserMessage.ForeColor = System.Drawing.Color.Green;
                    }
                }

                ClearForm();
                LoadUsers();
            }
            catch (Exception ex)
            {
                lblUserMessage.Text = "❌ Error: " + ex.Message;
                lblUserMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void gvUsers_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            int id = Convert.ToInt32(gvUsers.DataKeys[e.NewEditIndex].Value);
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM users WHERE id = @id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", id);
                conn.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        hfUserId.Value = id.ToString();
                        txtUsername.Text = reader["username"].ToString();
                        txtEmail.Text = reader["email"].ToString();
                        txtPassword.Text = ""; // Never show hashed password
                        ddlRole.SelectedValue = reader["role"].ToString();

                        btnAddUser.Text = "Update User";
                        btnCancel.Visible = true;
                    }
                }
            }
        }

        protected void gvUsers_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
            string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM users WHERE id = @id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();

                    lblUserMessage.Text = "✅ User deleted successfully!";
                    lblUserMessage.ForeColor = System.Drawing.Color.Green;
                }

                LoadUsers();
            }
            catch (Exception ex)
            {
                lblUserMessage.Text = "❌ Error: " + ex.Message;
                lblUserMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtUsername.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            ddlRole.SelectedIndex = 0;
            hfUserId.Value = "";
            btnAddUser.Text = "Add User";
            btnCancel.Visible = false;
        }

        private string ComputeSha256Hash(string rawData)
        {
            using (SHA256 sha256Hash = SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
                StringBuilder builder = new StringBuilder();

                foreach (var b in bytes)
                    builder.Append(b.ToString("x2"));

                return builder.ToString();
            }
        }
    }
}
