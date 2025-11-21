using System;
using System.Data.SqlClient;
using System.Configuration;

namespace GroceryStore
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadDashboard();
        }

        private void LoadDashboard()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Products", con);
                lblTotalProducts.Text = cmd1.ExecuteScalar().ToString();

                SqlCommand cmd2 = new SqlCommand("SELECT COUNT(*) FROM Orders", con);
                lblTotalOrders.Text = cmd2.ExecuteScalar().ToString();

                SqlCommand cmd3 = new SqlCommand("SELECT COUNT(*) FROM Orders WHERE Status='Delivered'", con);
                lblDelivered.Text = cmd3.ExecuteScalar().ToString();
            }
        }
    }
}
