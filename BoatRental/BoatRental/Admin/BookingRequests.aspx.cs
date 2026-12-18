using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.Admin
{
    public partial class BookingRequests : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if Admin ID is available in session
            if (Session["admin_id"] == null)
            {
                Response.Redirect("LoginAdmin.aspx"); // Redirect to login if session is missing
            }


            lblMsg.Visible = false;
            pUpdateOrderStatus.Visible = false;

            if (!IsPostBack)
            {
                LoadBookingRequests();
            }
        }

        // Method to load booking requests and bind to the repeater
        private void LoadBookingRequests()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        br.booking_id, 
                        br.user_id, 
                        u.full_name AS user_name, 
                        u.email AS user_email, 
                        br.boat_id, 
                        b.Name AS boat_name, 
                        br.booking_date, 
                        br.number_of_people, 
                        br.status, 
                        br.enquiry, 
                        br.created_at
                    FROM BoatBookingRequests br
                    JOIN Users u ON br.user_id = u.user_id
                    JOIN Boats b ON br.boat_id = b.boat_id";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rBoatstatus.DataSource = dt;
                rBoatstatus.DataBind();
            }
        }

        //protected void rOrderStatus_ItemCommand(object source, RepeaterCommandEventArgs e)
        //{
        //    using (SqlConnection con = new SqlConnection(connString))
        //    {
        //        string query = @"SELECT status FROM BoatBookingRequests";

        //        SqlDataAdapter da = new SqlDataAdapter(query, con);
        //        DataTable dt = new DataTable();
        //        da.Fill(dt);

        //        ddlBoatStatus.SelectedValue = dt.Rows[0]["status"].ToString();
        //        hdnId.Value = dt.Rows[0]["booking_id"].ToString();
        //        pUpdateOrderStatus.Visible = true;
        //        LinkButton btn = e.Item.FindControl("lnkEdit") as LinkButton;
        //        btn.CssClass = "badge badge-warning";
        //    }
        //}

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                int bookingId = Convert.ToInt32(hdnId.Value);
                string newStatus = ddlBoatStatus.SelectedValue;

                if (newStatus != "0" && bookingId > 0)
                {
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        string query = "UPDATE BoatBookingRequests SET status = @status WHERE booking_id = @bookingId";
                        SqlCommand cmd = new SqlCommand(query, con);
                        cmd.Parameters.AddWithValue("@status", newStatus);
                        cmd.Parameters.AddWithValue("@bookingId", bookingId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }

                    lblMsg.CssClass = "alert alert-success";
                    lblMsg.Text = "Booking status updated successfully!";
                    lblMsg.Visible = true;
                    LoadBookingRequests();
                }
            }
            catch (Exception ex)
            {
                // Log or handle the error as needed
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Text = "Error updating booking status: " + ex.Message;
                lblMsg.Visible = true;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pUpdateOrderStatus.Visible = false;
        }


        protected void rBoatstatus_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            lblMsg.Visible = false;
            if (e.CommandName == "edit")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);
                hdnId.Value = bookingId.ToString();

                // Show the panel to update status
                pUpdateOrderStatus.Visible = true;

                // Fetch current status from the database
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT status FROM BoatBookingRequests WHERE booking_id = @bookingId";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@bookingId", bookingId);

                    con.Open();
                    object status = cmd.ExecuteScalar();
                    con.Close();

                    if (status != null)
                    {
                        SelectedId.Text = bookingId.ToString();
                        ddlBoatStatus.SelectedValue = status.ToString();
                    }
                }
            }
        }
    }
}