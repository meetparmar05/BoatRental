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
    public partial class Dashboard : System.Web.UI.Page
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
                FetchCounts();
            }
        }

        /// <summary>
        /// Fetches counts for Users, Categories, Boats, Bookings (Pending, Confirmed, Cancelled), and Feedbacks from the database
        /// and binds them to the respective literal controls.
        /// </summary>
        private void FetchCounts()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    // Open the database connection
                    conn.Open();

                    // Fetch the Users count
                    SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users", conn);
                    litUserCount.Text = cmdUsers.ExecuteScalar().ToString();

                    // Fetch the Categories count
                    SqlCommand cmdCategories = new SqlCommand("SELECT COUNT(*) FROM Categories", conn);
                    litCategoryCount.Text = cmdCategories.ExecuteScalar().ToString();

                    // Fetch the Boats count
                    SqlCommand cmdBoats = new SqlCommand("SELECT COUNT(*) FROM Boats", conn);
                    litBoatCount.Text = cmdBoats.ExecuteScalar().ToString();

                    // Fetch the Total Booking Requests count
                    SqlCommand cmdTotalBookings = new SqlCommand("SELECT COUNT(*) FROM BoatBookingRequests", conn);
                    litBookingCount.Text = cmdTotalBookings.ExecuteScalar().ToString();

                    // Fetch the Confirmed Booking Requests count
                    SqlCommand cmdConfirmedBookings = new SqlCommand("SELECT COUNT(*) FROM BoatBookingRequests WHERE status = 'Confirmed'", conn);
                    litConfirmedBooking.Text = cmdConfirmedBookings.ExecuteScalar().ToString();

                    // Fetch the Pending Booking Requests count
                    SqlCommand cmdPendingBookings = new SqlCommand("SELECT COUNT(*) FROM BoatBookingRequests WHERE status = 'Pending'", conn);
                    litPendingBooking.Text = cmdPendingBookings.ExecuteScalar().ToString();

                    // Fetch the Cancelled Booking Requests count
                    SqlCommand cmdCancelledBookings = new SqlCommand("SELECT COUNT(*) FROM BoatBookingRequests WHERE status = 'Cancelled'", conn);
                    litCancelledBooking.Text = cmdCancelledBookings.ExecuteScalar().ToString();

                    // Fetch the Feedbacks count
                    SqlCommand cmdFeedbacks = new SqlCommand("SELECT COUNT(*) FROM ContactUs", conn);
                    litContactCount.Text = cmdFeedbacks.ExecuteScalar().ToString();
                }
                catch (Exception ex)
                {
                    // Handle any database connection or execution errors
                    // Log error (e.g., log to a file or show a friendly error message)
                    Response.Write($"<script>alert('Error: {ex.Message}');</script>");
                }
            }
        }
    }
}