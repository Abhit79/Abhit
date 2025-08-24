using System;
using System.Web.UI;

namespace LearnXAcademy.Pages.Public
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: run on every page load
        }

        void successMsg(string message)
        {
            lblStatus.Text = message;
            lblStatus.ForeColor = System.Drawing.Color.Red;
        }

        protected void SendMsg_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string message = txtMessage.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(message))
            {
                lblStatus.Text = "All fields are required.";
                lblStatus.ForeColor = System.Drawing.Color.Red;
            }
            else
            {
                // You can later save this to a database or send via email
                successMsg("Thank you! Your message has been sent.");

                // Clear form fields
                txtName.Text = "";
                txtEmail.Text = "";
                txtMessage.Text = "";
            }
        }
    }
}
