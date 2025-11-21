using System;
using System.Configuration;
using System.Data.SqlClient;

namespace GroceryStore
{
    public partial class Contact : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["GroceryDB"].ConnectionString;

        protected void btnSend_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "INSERT INTO ContactMessages (Name, Email, Message, SentDate) VALUES (@Name, @Email, @Message, GETDATE())";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMsg.Text = "✅ Thank you! We’ll get back to you soon.";
                txtName.Text = txtEmail.Text = txtMessage.Text = "";
            }
        }
    }
}
