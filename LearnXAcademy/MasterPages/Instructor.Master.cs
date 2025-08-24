using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnXAcademy.MasterPages
{
    public partial class Instructor : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Optionally, set admin name here, e.g.
                // lblAdminName.Text = Session["AdminName"]?.ToString() ?? "Admin";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear session or authentication
            Session.Clear();
            Session.Abandon();

            // If using FormsAuthentication
            FormsAuthentication.SignOut();

            // Redirect to login page (adjust URL as necessary)
            Response.Redirect("~/Pages/Account/Login.aspx");
        }
    }
}