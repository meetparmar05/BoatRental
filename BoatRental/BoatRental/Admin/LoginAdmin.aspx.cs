using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.Admin
{
    public partial class LoginAdmin : System.Web.UI.Page
    {
        // Database connection string (replace with your actual connection string)
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation globally for pages using this MasterPage
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            // Check if session data exists (for example, user_id or any relevant session variable)
            if (Session["admin_id"] != null)
            {
                // If session data exists, redirect to Default.aspx
                Response.Redirect("Dashboard.aspx");
            }

        }

        protected void LoginButton_Click(object sender, EventArgs e)
        {
            string Username = UsernameTextBox.Text.Trim();
            string password = PasswordTextBox.Text.Trim();


            // SQL query to check the credentials and fetch the user_id
            string query = "SELECT admin_id FROM Admins WHERE username = @username AND password = @Password";

            // Using SqlConnection and SqlCommand to execute the query
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@username", Username);
                cmd.Parameters.AddWithValue("@Password", password); // Ensure that password is hashed in real application

                try
                {
                    conn.Open();
                    object result = cmd.ExecuteScalar(); // ExecuteScalar returns the admin_id

                    if (result != null)
                    {
                        // Successful login: Store the admin_id in the session
                        Session["admin_id"] = result;

                        // Redirect to another page (e.g., Dashboard)
                        Response.Redirect("Dashboard.aspx");
                    }
                    else
                    {
                        // Invalid credentials
                        lblMsg.Text = "Invalid Username or Password!";
                        lblMsg.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    // Handle exceptions (e.g., database connection errors)
                    lblMsg.Text = "An error occurred while logging in. Please try again later.";
                    lblMsg.Visible = true;
                }
            }
        }
    }
}