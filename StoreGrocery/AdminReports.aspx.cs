using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GroceryStore.Admin
{
    public partial class AdminReports : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
                LoadRecentOrders();
            }
        }

        private void LoadDashboardStats()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                // Total Users
                SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users", con);
                lblUsers.Text = cmdUsers.ExecuteScalar().ToString();

                // Total Products
                SqlCommand cmdProducts = new SqlCommand("SELECT COUNT(*) FROM Products", con);
                lblProducts.Text = cmdProducts.ExecuteScalar().ToString();

                // Total Orders
                SqlCommand cmdOrders = new SqlCommand("SELECT COUNT(*) FROM Orders", con);
                lblOrders.Text = cmdOrders.ExecuteScalar().ToString();

                // Total Revenue
                SqlCommand cmdRevenue = new SqlCommand("SELECT ISNULL(SUM(TotalAmount), 0) FROM Orders", con);
                decimal revenue = Convert.ToDecimal(cmdRevenue.ExecuteScalar());
                lblRevenue.Text = "₹" + revenue.ToString("N2");

                con.Close();
            }
        }

        private void LoadRecentOrders()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT TOP 10 OrderID, UserName, OrderDate, TotalAmount, Status FROM Orders ORDER BY OrderDate DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridViewOrders.DataSource = dt;
                GridViewOrders.DataBind();
            }
        }
    }
}
