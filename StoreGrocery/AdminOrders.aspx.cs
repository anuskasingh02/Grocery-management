using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GroceryStore
{
    public partial class AdminOrder : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindOrders();
        }

        private void BindOrders()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT OrderID, UserName, TotalAmount, PaymentMode, Status, OrderDate FROM Orders ORDER BY OrderDate DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MarkDelivered")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                UpdateOrderStatus(orderId, "Delivered");
                BindOrders(); // refresh after update
            }
        }

        private void UpdateOrderStatus(int orderId, string newStatus)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "UPDATE Orders SET Status = @Status WHERE OrderID = @OrderID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", newStatus);
                cmd.Parameters.AddWithValue("@OrderID", orderId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
