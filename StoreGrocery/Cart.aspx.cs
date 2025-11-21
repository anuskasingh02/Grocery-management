using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GroceryStore
{
    public partial class Cart : System.Web.UI.Page
    {
        private readonly string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Redirect if not logged in
                string user = GetCurrentUserOrRedirect();
                if (user == null) return;

                BindCart(user);
            }
        }

        /// <summary>
        /// Return the current username from session ("UserName" or "username").
        /// If missing, redirect to login and return null.
        /// </summary>
        private string GetCurrentUserOrRedirect()
        {
            // Normalize to a single key
            string user =
                (Session["UserName"] as string) ??
                (Session["username"] as string);

            if (string.IsNullOrWhiteSpace(user))
            {
                // not logged in — redirect to login with return url
                string returnUrl = Server.UrlEncode(Request.RawUrl);
                Response.Redirect("UserLogin.aspx?returnUrl=" + returnUrl, endResponse: true);
                return null;
            }

            // Optionally normalize the session key for the rest of the app
            Session["UserName"] = user;
            return user;
        }

        private void BindCart(string username)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
SELECT P.ProductID, P.ProductName, P.Price, P.ImageUrl
FROM AddToCart C
JOIN Products P ON P.ProductID = C.ProductID
WHERE C.UserName = @UserName
ORDER BY C.AddedDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserName", username);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        GridView1.DataSource = dt;
                        GridView1.DataBind();

                        decimal total = 0m;
                        foreach (DataRow r in dt.Rows)
                            total += Convert.ToDecimal(r["Price"]);

                        lblTotal.Text = total.ToString("N2");
                    }
                }
            }
        }

        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "RemoveItem")
            {
                string user = GetCurrentUserOrRedirect();
                if (user == null) return;

                int productId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();
                    string del = "DELETE TOP (1) FROM AddToCart WHERE UserName=@U AND ProductID=@P"; // remove one row (one qty)
                    using (SqlCommand cmd = new SqlCommand(del, con))
                    {
                        cmd.Parameters.AddWithValue("@U", user);
                        cmd.Parameters.AddWithValue("@P", productId);
                        cmd.ExecuteNonQuery();
                    }
                }

                BindCart(user);
            }
        }

        protected void btnBuy_Click(object sender, EventArgs e)
        {
            string user = GetCurrentUserOrRedirect();
            if (user == null) return;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                SqlTransaction tx = con.BeginTransaction();
                try
                {
                    // Create order header with total from label (fallback to 0)
                    decimal total = 0m;
                    decimal.TryParse(lblTotal.Text, out total);

                    string insOrder = @"
INSERT INTO Orders (UserName, Address, Contact, PaymentMode, TotalAmount, OrderDate, Status)
VALUES (@U, @Addr, @Contact, @Pay, @Total, GETDATE(), 'Pending');
SELECT CAST(SCOPE_IDENTITY() AS INT);";

                    int orderId;
                    using (SqlCommand cmd = new SqlCommand(insOrder, con, tx))
                    {
                        cmd.Parameters.AddWithValue("@U", user);
                        cmd.Parameters.AddWithValue("@Addr", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@Contact", txtContact.Text.Trim());
                        cmd.Parameters.AddWithValue("@Pay", rblPayment.SelectedValue);
                        cmd.Parameters.AddWithValue("@Total", total);
                        orderId = (int)cmd.ExecuteScalar();
                    }

                    // Insert details from AddToCart snapshot
                    string insDetails = @"
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price)
SELECT @OID, C.ProductID, C.Quantity, P.Price
FROM AddToCart C
JOIN Products P ON P.ProductID = C.ProductID
WHERE C.UserName = @U;";

                    using (SqlCommand cmd2 = new SqlCommand(insDetails, con, tx))
                    {
                        cmd2.Parameters.AddWithValue("@OID", orderId);
                        cmd2.Parameters.AddWithValue("@U", user);
                        cmd2.ExecuteNonQuery();
                    }

                    // Clear cart
                    string clear = "DELETE FROM AddToCart WHERE UserName=@U";
                    using (SqlCommand cmd3 = new SqlCommand(clear, con, tx))
                    {
                        cmd3.Parameters.AddWithValue("@U", user);
                        cmd3.ExecuteNonQuery();
                    }

                    tx.Commit();

                    // Stash info for success page (optional)
                    Session["OrderID"] = orderId;
                    Session["OrderTotal"] = total;

                    Response.Redirect("OrderSuccess.aspx", endResponse: true);
                }
                catch
                {
                    tx.Rollback();
                    // You can add a visible error label if you like:
                    // lblError.Text = "Order failed. Please try again.";
                    throw;
                }
            }
        }
    }
}
