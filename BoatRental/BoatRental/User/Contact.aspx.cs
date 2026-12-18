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
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //// Check if user ID is available in session
            if (Session["user_id"] != null)
            {
                int userId = Convert.ToInt32(Session["user_id"]);
                FetchUserDetails(userId);
            }
            else
            {
                Response.Redirect("Login.aspx"); // Redirect to login if session is missing
            }
        }

        private void FetchUserDetails(int userId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT full_name, email, mobile_no FROM Users WHERE user_id = @UserId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserId", userId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblName.Text = reader["full_name"].ToString();
                    lblEmail.Text = reader["email"].ToString();
                    lblContact.Text = reader["mobile_no"].ToString();
                }

                conn.Close();
            }
        }

        protected void ContactButton_Click(object sender, EventArgs e)
        {
            if (Session["user_id"] != null)
            {
                string subject = SubjectTextBox.Text.Trim();
                string message = MessageTextBox.Text.Trim();
                int userId = Convert.ToInt32(Session["user_id"]);

                InsertMessageIntoDatabase(subject, message, userId);
            }
            else
            {
                lblMsg.Text = "Session expired. Please log in again.";
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Visible = true;
            }
        }

        private void InsertMessageIntoDatabase(string subject, string message, int userId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO ContactUs (subject, message, user_id) VALUES (@Subject, @Message, @UserId)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Subject", subject);
                cmd.Parameters.AddWithValue("@Message", message);
                cmd.Parameters.AddWithValue("@UserId", userId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                lblMsg.Text = "Message sent successfully!";
                lblMsg.CssClass = "text-success alert alert-successful";
                lblMsg.Visible = true;

                // Clear the input fields
                SubjectTextBox.Text = string.Empty;
                MessageTextBox.Text = string.Empty;
            }
        }
    }
}