using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GroceryStore
{
    public partial class UserDashboard : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        private void BindProducts()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT ProductID, ProductName, Category, Price, ImageUrl FROM Products ORDER BY ProductID DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                RepeaterProducts.DataSource = dt;
                RepeaterProducts.DataBind();
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            // ✅ Step 1: Check login
            if (Session["UserName"] == null)
            {
                Response.Redirect("UserLogin.aspx");
                return;
            }

            string username = Session["UserName"].ToString();

            // ✅ Step 2: Find which button was clicked
            System.Web.UI.WebControls.Button btn = (System.Web.UI.WebControls.Button)sender;
            string productId = btn.CommandArgument;

            // ✅ Step 3: Insert into AddToCart
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                // Check if this product already exists in the cart for this user
                string checkQuery = "SELECT COUNT(*) FROM AddToCart WHERE UserName=@UserName AND ProductID=@ProductID";
                SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
                cmdCheck.Parameters.AddWithValue("@UserName", username);
                cmdCheck.Parameters.AddWithValue("@ProductID", productId);

                int count = Convert.ToInt32(cmdCheck.ExecuteScalar());

                if (count == 0)
                {
                    // Insert new product into cart
                    string insertQuery = "INSERT INTO AddToCart (UserName, ProductID, Quantity) VALUES (@UserName, @ProductID, 1)";
                    SqlCommand cmdInsert = new SqlCommand(insertQuery, con);
                    cmdInsert.Parameters.AddWithValue("@UserName", username);
                    cmdInsert.Parameters.AddWithValue("@ProductID", productId);
                    cmdInsert.ExecuteNonQuery();
                }
                else
                {
                    // Update quantity if product already exists
                    string updateQuery = "UPDATE AddToCart SET Quantity = Quantity + 1 WHERE UserName=@UserName AND ProductID=@ProductID";
                    SqlCommand cmdUpdate = new SqlCommand(updateQuery, con);
                    cmdUpdate.Parameters.AddWithValue("@UserName", username);
                    cmdUpdate.Parameters.AddWithValue("@ProductID", productId);
                    cmdUpdate.ExecuteNonQuery();
                }

                con.Close();
            }

            // ✅ Step 4: Redirect to Cart after adding
            Response.Redirect("Cart.aspx");
        }
    }
}
