using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LearnXAcademy.Pages.Account
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.Clear(); // Clear all session data
            Session.Abandon(); // Optional: abandon session

            Response.Redirect("Login.aspx");
        }
    }
}