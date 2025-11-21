using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace GroceryStore
{
    public partial class UserLogin : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // No need to reload anything unless postback
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Quick admin login check
            if (email == "admin@grocery.com" && password == "admin123")
            {
                Session["AdminName"] = "Admin";
                Response.Redirect("AdminDashboard.aspx");
                return;
            }

            // Check user login from database
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM Users WHERE Email=@Email AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.HasRows)
                {
                    dr.Read();
                    string userName = dr["FullName"].ToString();

                    // Store session data
                    Session["UserName"] = userName;
                    Session["UserEmail"] = email;

                    // Redirect to user dashboard
                    Response.Redirect("UserDashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "Invalid email or password!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}
