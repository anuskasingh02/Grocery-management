using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GroceryStore
{
    public partial class UserViewOrders : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindOrders();
        }

        private void BindOrders()
        {
            if (Session["UserName"] == null)
            {
                Response.Redirect("UserLogin.aspx");
                return;
            }

            string user = Session["UserName"].ToString();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT OrderID, TotalAmount, PaymentMode, Status, OrderDate FROM Orders WHERE UserName = @UserName ORDER BY OrderDate DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserName", user);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}
