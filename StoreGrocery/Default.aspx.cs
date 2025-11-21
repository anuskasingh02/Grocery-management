using System;

namespace GroceryStore
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGetStarted_Click(object sender, EventArgs e)
        {
            // Redirect to login page (same for user and admin)
            Response.Redirect("UserLogin.aspx");
        }
    }
}
