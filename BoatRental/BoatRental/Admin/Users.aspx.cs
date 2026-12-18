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
    public partial class Users : System.Web.UI.Page
    {
        // Get connection string from web.config
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if Admin ID is available in session
            if (Session["admin_id"] == null)
            {
                Response.Redirect("LoginAdmin.aspx"); // Redirect to login if session is missing
            }


            if (!IsPostBack)
            {
                BindUsers();
            }
        }

        // Method to bind users data to the Repeater
        private void BindUsers()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT user_id, full_name, email, mobile_no, created_at FROM Users ORDER BY created_at DESC;";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.HasRows)
                        {
                            rUsers.DataSource = reader;
                            rUsers.DataBind();
                        }
                        else
                        {
                            rUsers.DataSource = null;
                            rUsers.DataBind();
                            lblMsg.Text = "No users found.";
                            lblMsg.CssClass = "alert alert-warning";
                            lblMsg.Visible = true;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "An error occurred while loading data: " + ex.Message;
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Visible = true;
            }
        }

        protected void rUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                DeleteUser(userId);
            }
        }

        // Method to delete a user record from the database
        private void DeleteUser(int userId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Users WHERE user_id = @user_id";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@user_id", userId);
                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            lblMsg.Text = "User deleted successfully.";
                            lblMsg.CssClass = "alert alert-success";
                        }
                        else
                        {
                            lblMsg.Text = "Unable to delete the user.";
                            lblMsg.CssClass = "alert alert-warning";
                        }

                        lblMsg.Visible = true;
                        BindUsers(); // Rebind the users data after deletion
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "An error occurred while deleting the user: " + ex.Message;
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Visible = true;
            }
        }

    }
}