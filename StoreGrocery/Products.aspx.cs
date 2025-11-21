using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace GroceryStore
{
    public partial class Products : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindProducts("All");
        }

        private void BindProducts(string category)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM Products";
                if (category != "All")
                    query += " WHERE Category = @Category";

                SqlCommand cmd = new SqlCommand(query, con);
                if (category != "All")
                    cmd.Parameters.AddWithValue("@Category", category);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                RepeaterProducts.DataSource = dt;
                RepeaterProducts.DataBind();
            }
        }

        protected void Filter_Click(object sender, EventArgs e)
        {
            System.Web.UI.WebControls.Button btn = (System.Web.UI.WebControls.Button)sender;
            string category = btn.CommandArgument;
            BindProducts(category);
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            System.Web.UI.WebControls.Button btn = (System.Web.UI.WebControls.Button)sender;
            string productId = btn.CommandArgument;

            if (Session["cart"] == null)
                Session["cart"] = productId;
            else
                Session["cart"] += "," + productId;

            string script = "alert('Product added to cart successfully!');";
            ScriptManager.RegisterStartupScript(this, GetType(), "msg", script, true);
        }
    }
}
