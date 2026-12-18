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
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if session data exists (for example, user_id or any relevant session variable)
            if (Session["user_id"] != null)
            {
                // If session data exists, redirect to Default.aspx
                Response.Redirect("Default.aspx");
            }
        }

        protected void RegisterButton_Click(object sender, EventArgs e)
        {
            // Retrieve user input from the form
            string fullName = FullNameTextBox.Text.Trim();
            string email = EmailTextBox.Text.Trim();
            string password = PasswordTextBox.Text.Trim();
            string contactNo = ContactTextBox.Text.Trim();

            try
            {
                // Database connection string from Web.config
                string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // SQL query to insert user details
                    string query = "INSERT INTO Users (full_name, email, password, mobile_no) VALUES (@FullName, @Email, @Password, @ContactNo)";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        // Add parameters to the SQL query
                        command.Parameters.AddWithValue("@FullName", fullName);
                        command.Parameters.AddWithValue("@Email", email);
                        command.Parameters.AddWithValue("@Password", password); // Ideally, hash the password before saving
                        command.Parameters.AddWithValue("@ContactNo", contactNo);

                        // Open connection and execute query
                        connection.Open();
                        int rowsAffected = command.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Registration successful
                            Response.Write("<script>alert('Registration successful!');</script>");
                            Response.Redirect("Login.aspx");
                        }
                        else
                        {
                            // Registration failed
                            Response.Write("<script>alert('Registration failed. Please try again.');</script>");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle exceptions (e.g., database connection issues)
                Response.Write("<script>alert('An error occurred: " + ex.Message + "');</script>");
            }
        
        }
    }
}