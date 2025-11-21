using System;

namespace GroceryStore
{
    public partial class OrderSuccess : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Prevent direct access
            if (!IsPostBack)
            {
                if (Session["UserName"] == null)
                {
                    Response.Redirect("UserLogin.aspx");
                }
                else
                {
                    // Display order details if available
                    if (Session["OrderID"] != null)
                        lblOrderID.Text = Session["OrderID"].ToString();

                    if (Session["OrderTotal"] != null)
                        lblTotal.Text = Session["OrderTotal"].ToString();

                    lblDate.Text = DateTime.Now.ToString("dd MMM yyyy, hh:mm tt");
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            // Redirect user to their dashboard after order success
            if (Session["UserName"] != null)
                Response.Redirect("UserDashboard.aspx");
            else
                Response.Redirect("UserLogin.aspx");
        }
    }
}
