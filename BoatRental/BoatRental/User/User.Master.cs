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
    public partial class User : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation globally for pages using this MasterPage
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;


            if (Session["user_id"] != null)
            {
                // User is logged in
                LoggedOutPlaceHolder.Visible = false;
                LoggedInPlaceHolder.Visible = true;

                // Fetch the username from the database based on user_id
                int userId = Convert.ToInt32(Session["user_id"]);
                lblUserName.Text = GetUserNameById(userId);
            }
            else
            {
                // User is not logged in
                LoggedOutPlaceHolder.Visible = true;
                LoggedInPlaceHolder.Visible = false;
            }
        }


        private string GetUserNameById(int userId)
        {
            string userName = string.Empty;
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "SELECT full_name FROM Users WHERE user_id = @UserID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        userName = reader["full_name"].ToString();
                    }
                }
            }

            return userName;
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("user_id");
            Session.Remove("user_name");

            // Redirect to the homepage or login page
            Response.Redirect("Default.aspx");

            // Clear the session for the logged-in user only
            // Session["user_id"] = null;
            // Session["user_name"] = null;


            // Clear the session
            //Session.Clear();
            // Abandon the session
            //Session.Abandon();

        }
    }
}