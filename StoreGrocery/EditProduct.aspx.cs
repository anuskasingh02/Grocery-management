using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace GroceryStore
{
    public partial class EditProduct : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int productId = Convert.ToInt32(Request.QueryString["id"]);
                    LoadProductDetails(productId);
                }
                else
                {
                    Response.Redirect("ManageProducts.aspx");
                }
            }
        }

        private void LoadProductDetails(int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM Products WHERE ProductID = @ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ID", id);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    hfProductID.Value = dr["ProductID"].ToString();
                    txtName.Text = dr["ProductName"].ToString();
                    txtPrice.Text = dr["Price"].ToString();
                    ddlCategory.SelectedValue = dr["Category"].ToString();
                    imgProduct.ImageUrl = ResolveUrl(dr["ImageUrl"].ToString());
                }
                con.Close();
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string imagePath = imgProduct.ImageUrl;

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
                string query = "UPDATE Products SET ProductName=@Name, Category=@Category, Price=@Price, ImageUrl=@ImageUrl WHERE ProductID=@ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Category", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));
                cmd.Parameters.AddWithValue("@ImageUrl", imagePath);
                cmd.Parameters.AddWithValue("@ID", Convert.ToInt32(hfProductID.Value));

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("ManageProducts.aspx");
        }
    }
}
