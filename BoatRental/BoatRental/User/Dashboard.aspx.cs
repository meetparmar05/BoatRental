using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.User
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userId = Convert.ToInt32(Session["user_id"]);

                if (userId > 0) // Ensure valid user ID
                {
                    LoadUserDetails(userId);
                    LoadBookingHistory(userId);
                }
                else
                {
                    // Redirect to login or show an error if user ID is invalid
                    Response.Redirect("Login.aspx");
                }
            }
        }


        private void LoadUserDetails(int userId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT full_name, email, mobile_no, created_at
                    FROM Users
                    WHERE user_id = @UserId";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserId", userId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    // Populate labels
                    lblUsername.Text = $"@{reader["full_name"]}";
                    lblEmail.Text = reader["email"].ToString();
                    lblMobileNo.Text = reader["mobile_no"].ToString();
                    lblCreatedDate.Text = Convert.ToDateTime(reader["created_at"]).ToString("MMMM dd, yyyy");
                }
                conn.Close();
            }
        }

        private void LoadBookingHistory(int userId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
    SELECT 
        b.Name AS Boat_Name,
        b.price AS Price,
        br.booking_date AS Booking_Date,
        br.number_of_people AS Number_Of_People,
        br.enquiry AS Enquiry,
        br.status AS Status,
        c.category_name AS CategoryName,
        bi.image_path,
        bi.image_path1,
        bi.image_path2,
        bi.image_path3
    FROM BoatBookingRequests br
    INNER JOIN Boats b ON br.boat_id = b.boat_id
    INNER JOIN Categories c ON b.category_id = c.category_id
    LEFT JOIN BoatImages bi ON b.boat_id = bi.boat_id
    WHERE br.user_id = @UserId";


                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rBookingHistory.DataSource = dt;
                    rBookingHistory.DataBind();
                }
                else
                {
                    //lblMsg.Text = "No booking history available.";
                }
            }
        }
        //private int GetCurrentUserId()
        //{
        //    // Fetch user ID from the query string
        //    string idParam = Request.QueryString["id"];
        //    if (int.TryParse(idParam, out int userId))
        //    {
        //        return userId;
        //    }

        //    return 0; // Return 0 if the query string is invalid
        //}

        protected void rBookingHistory_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {

        }
    }
}