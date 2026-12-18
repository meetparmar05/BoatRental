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
    public partial class Contacts : System.Web.UI.Page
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
                BindContacts();
            }
        }

        // Method to bind data to the Repeater
        private void BindContacts()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT c.contact_id, u.full_name, u.email, u.mobile_no, c.subject, c.message, c.created_at " +
                        "FROM ContactUs c LEFT JOIN Users u ON c.user_id = u.user_id ORDER BY c.created_at DESC;";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.HasRows)
                        {
                            rContacts.DataSource = reader;
                            rContacts.DataBind();
                        }
                        else
                        {
                            rContacts.DataSource = null;
                            rContacts.DataBind();
                            lblMsg.Text = "No contact records found.";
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

        protected void rContacts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                int contactId = Convert.ToInt32(e.CommandArgument);
                DeleteContact(contactId);
            }
        }

        // Method to delete a contact record
        private void DeleteContact(int contactId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM ContactUs WHERE contact_id = @contact_id";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@contact_id", contactId);
                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            lblMsg.Text = "Contact deleted successfully.";
                            lblMsg.CssClass = "alert alert-success";
                        }
                        else
                        {
                            lblMsg.Text = "Unable to delete the contact.";
                            lblMsg.CssClass = "alert alert-warning";
                        }

                        lblMsg.Visible = true;
                        BindContacts(); // Rebind the data after deletion
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "An error occurred while deleting the contact: " + ex.Message;
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Visible = true;
            }
        }

    }
}