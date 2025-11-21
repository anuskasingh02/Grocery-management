using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace GroceryStore
{
    public partial class ManageProducts : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindProducts();
        }

        // ✅ Load all products into grid
        private void BindProducts()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM Products ORDER BY ProductID DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // ✅ Add new product
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string imagePath = "~/ProductImages/noimage.png";

            // Save uploaded image file
            if (fuImage.HasFile)
            {
                string folder = Server.MapPath("~/ProductImages/");
                if (!Directory.Exists(folder))
                    Directory.CreateDirectory(folder);

                string fileName = Path.GetFileName(fuImage.FileName);
                string savePath = Path.Combine(folder, fileName);
                fuImage.SaveAs(savePath);

                imagePath = "~/ProductImages/" + fileName;
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "INSERT INTO Products (ProductName, Category, Price, ImageUrl) VALUES (@Name, @Category, @Price, @ImageUrl)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Value);
                cmd.Parameters.AddWithValue("@Category", ddlCategory.Value);
                cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Value));
                cmd.Parameters.AddWithValue("@ImageUrl", imagePath);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            ClearForm();
            BindProducts();
        }

        // ✅ Handle Edit / Delete buttons
        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteProduct")
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();

                    // 🔹 Step 1: Delete related order details
                    string delOrderDetails = "DELETE FROM OrderDetails WHERE ProductID=@ID";
                    SqlCommand cmdOrder = new SqlCommand(delOrderDetails, con);
                    cmdOrder.Parameters.AddWithValue("@ID", id);
                    cmdOrder.ExecuteNonQuery();

                    // 🔹 Step 2: Delete related cart items
                    string delCart = "DELETE FROM AddToCart WHERE ProductID=@ID";

                    SqlCommand cmdCart = new SqlCommand(delCart, con);
                    cmdCart.Parameters.AddWithValue("@ID", id);
                    cmdCart.ExecuteNonQuery();

                    // 🔹 Step 3: Delete product itself
                    string delProduct = "DELETE FROM Products WHERE ProductID=@ID";
                    SqlCommand cmdProd = new SqlCommand(delProduct, con);
                    cmdProd.Parameters.AddWithValue("@ID", id);
                    cmdProd.ExecuteNonQuery();
                }

                BindProducts(); // refresh grid after delete
            }
            else if (e.CommandName == "EditProduct")
            {
                Response.Redirect("EditProduct.aspx?id=" + id);
            }
        }

        // ✅ Clear fields after adding
        private void ClearForm()
        {
            txtName.Value = "";
            txtPrice.Value = "";
            ddlCategory.Value = "";
        }
    }
}
