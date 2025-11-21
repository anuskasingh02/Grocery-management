using System;
using System.Data.SqlClient;
using System.Configuration;

namespace GroceryStore
{
    public partial class UserRegister : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "INSERT INTO Users (FullName, Email, Password, Contact, Address, Role) VALUES (@FullName, @Email, @Password, @Contact, @Address, 'User')";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@Contact", txtContact.Text);
                cmd.Parameters.AddWithValue("@Address", txtAddress.Text);

                con.Open();
                try
                {
                    cmd.ExecuteNonQuery();
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    lblMsg.Text = "Registration successful! Please login.";
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                }
            }
        }
    }
}
