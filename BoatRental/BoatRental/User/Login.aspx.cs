using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.User
{
    public partial class Login : System.Web.UI.Page
    {
        // Database connection string (replace with your actual connection string)
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if session data exists (for example, user_id or any relevant session variable)
            if (Session["user_id"] != null)
            {
                // If session data exists, redirect to Default.aspx
                Response.Redirect("Default.aspx");
            }
        }

        protected void LoginButton_Click(object sender, EventArgs e)
        {
            string email = EmailTextBox.Text.Trim();
            string password = PasswordTextBox.Text.Trim();


            // SQL query to check the credentials and fetch the user_id
            string query = "SELECT user_id FROM Users WHERE email = @Email AND password = @Password";

            // Using SqlConnection and SqlCommand to execute the query
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password); 

                try
                {
                    conn.Open();
                    object result = cmd.ExecuteScalar(); // ExecuteScalar returns the user_id

                    if (result != null)
                    {
                        // Successful login: Store the user_id in the session
                        Session["user_id"] = result;

                        // Redirect to another page (e.g., Dashboard)
                        Response.Redirect("Default.aspx");
                    }
                    else
                    {
                        // Invalid credentials
                        lblMsg.Text = "Invalid email or password!";
                        lblMsg.CssClass = "alert alert-danger";
                        lblMsg.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    // Handle exceptions (e.g., database connection errors)
                    lblMsg.Text = "An error occurred while logging in. Please try again later.";
                    lblMsg.CssClass = "alert alert-danger";
                    lblMsg.Visible = true;
                    // Optionally log the error message
                    // Log.Error(ex.Message);
                }
            }
        }
    }
}