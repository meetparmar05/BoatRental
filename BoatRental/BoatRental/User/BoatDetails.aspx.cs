using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace BoatRental.User
{
    public partial class BoatDetails : System.Web.UI.Page
    {
        // Get connection string from web.config
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {

            #region Load User Name and Email Element in form start
            // Check if user ID is available in session
            if (Session["user_id"] != null)
            {
                int UserId = Convert.ToInt32(Session["user_id"]);
                FetchUserDetails(UserId);
            }
            else
            {
                Response.Redirect("Login.aspx"); // Redirect to login if session is missing
            }
            #endregion Load User Name and Email Element in form End




            #region Load The DatePicker Element in form start
            if (!IsPostBack) // Set date range for the date picker
            {
                SetDatePickerRange();
            }
            #endregion Load The DatePicker Element in form End




            #region Load Guest no. Drowpdown list Element in form start
            // Fetch and populate the guests dropdown based on the boat ID
            if (!IsPostBack)
            {
                string queryBoatId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(queryBoatId))
                {
                    // Fetch the number of guests from the Boats table based on the boatId
                    int totalGuests = GetGuestsByBoatId(queryBoatId);

                    if (totalGuests > 0)
                    {
                        // Populate the DropDownList with numbers from 1 to the number of guests
                        PopulateGuestDropdown(totalGuests);
                    }
                }
            }
            #endregion Load Guest no. Drowpdown list Element in form End 



            #region Load The Boat Description, Guests no., Build Year and BoatImages Base on id from Url start
            // Load boat details and images if the boat ID is valid
            if (!IsPostBack)
            {
                // Fetch the boat_id from the query string
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id) && int.TryParse(id, out int boatId))
                {
                    if (IsBoatIdValid(boatId)) // Check if the boat ID exists in the database
                    {
                        LoadBoatDetails(boatId); // function to fetch and display BoatDetailes
                        LoadBoatImages(boatId); // function to fetch and display BoatImages
                    }
                    else
                    {
                        // Redirect to error page if the boat ID is not found
                        Response.Redirect("Error.aspx");
                    }
                }
                else
                {
                    // Redirect or show an error if the ID is invalid
                    Response.Redirect("Error.aspx"); // Adjust to your error page
                }
            }
            #endregion Load The Boat Description, Guests no., Build Year and BoatImages Base on id from Url End
        }




        /// <summary>
        /// Checks if the given boat ID exists in the database.
        /// </summary>
        /// <param name="boatId">The boat ID to validate.</param>
        /// <returns>True if the boat ID exists, otherwise false.</returns>
        private bool IsBoatIdValid(int boatId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(1) FROM Boats WHERE boat_id = @boatId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@boatId", boatId);

                conn.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                conn.Close();

                return count > 0;
            }
        }




        /// <summary>
        /// Fetches and displays boat details based on the boat ID From Url.
        /// </summary>
        private void LoadBoatDetails(int boatId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT name AS Boat_Name, description, price, guests, build_year FROM Boats WHERE boat_id = @boatId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@boatId", boatId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    // Bind data to server controls
                    lblBoatName.Text = reader["Boat_Name"].ToString();
                    lblBoatDescription.Text = reader["description"].ToString();
                    lblPrice.Text = reader["price"].ToString();
                    lblGuests.Text = reader["guests"].ToString();
                    lblBuildYear.Text = reader["build_year"].ToString();
                }
                conn.Close();
            }
        }





        /// <summary>
        /// Loads and binds boat images to the repeater controls.
        /// </summary>
        private void LoadBoatImages(int boatId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT image_path AS ImagePath FROM BoatImages WHERE boat_id = @boatId
                    UNION ALL
                    SELECT image_path1 AS ImagePath FROM BoatImages WHERE boat_id = @boatId AND image_path1 IS NOT NULL
                    UNION ALL
                    SELECT image_path2 AS ImagePath FROM BoatImages WHERE boat_id = @boatId AND image_path2 IS NOT NULL
                    UNION ALL
                    SELECT image_path3 AS ImagePath FROM BoatImages WHERE boat_id = @boatId AND image_path3 IS NOT NULL";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@boatId", boatId);

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Bind data to Repeater
                rptImages.DataSource = dt;
                rptImages.DataBind();

                // Bind data to Repeater
                rptGalleryImages.DataSource = dt;
                rptGalleryImages.DataBind();

                conn.Close();
            }
        }




        /// <summary>
        /// Fetches User details from the database based on the user ID From Session.
        /// </summary>
        private void FetchUserDetails(int UserId)
        {
            // string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT full_name, email FROM Users WHERE user_id = @UserId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserId", UserId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblName.Text = reader["full_name"].ToString();
                    lblEmail.Text = reader["email"].ToString();
                    // lblContact.Text = reader["mobile_no"].ToString();
                }

                conn.Close();
            }
        }



        #region The Display Bookibg Date Calender with Validation Start
        /// <summary>
        /// Sets the minimum and maximum dates for the date picker.
        /// </summary>
        private void SetDatePickerRange()
        {
            DateTime today = DateTime.Now.Date;
            DateTime futureDate = today.AddMonths(1);

            txtTravelDate.Attributes["min"] = today.ToString("yyyy-MM-dd");
            txtTravelDate.Attributes["max"] = futureDate.ToString("yyyy-MM-dd");
        }
        protected void txtTravelDate_TextChanged(object sender, EventArgs e)
        {
            ValidateTravelDate();
            UpdatePanel1.Update(); // Ensure only the UpdatePanel content is refreshed
        }

        /// <summary>
        /// Validates the selected travel date.
        /// </summary>
        private void ValidateTravelDate()
        {
            if (string.IsNullOrEmpty(txtTravelDate.Text))
            {
                errorTravelDate.Text = "Travel Date is required.";
                errorTravelDate.Visible = true;
                return;
            }

            DateTime selectedDate;
            if (!DateTime.TryParse(txtTravelDate.Text, out selectedDate))
            {
                errorTravelDate.Text = "Invalid date format.";
                errorTravelDate.Visible = true;
                return;
            }

            DateTime today = DateTime.Now.Date;
            DateTime futureDate = today.AddMonths(1);

            if (selectedDate < today || selectedDate > futureDate)
            {
                errorTravelDate.Text = "Reservations are only allowed from today to one month ahead.";
                errorTravelDate.Visible = true;
            }
            else
            {
                errorTravelDate.Text = "";
                errorTravelDate.Visible = false;
            }
        }
        #endregion The Display Bookibg Date Calender with Validation End




        #region The Fetch the Guest Data and Display it in Dropdown Start
        /// <summary>
        /// Gets the maximum number of guests allowed for the boat.
        /// </summary>
        private int GetGuestsByBoatId(string queryBoatId)
        {
            int totalGuests = 0;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT guests FROM Boats WHERE boat_id = @boatId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@boatId", queryBoatId);
                    conn.Open();

                    // Execute the query and get the number of guests
                    object result = cmd.ExecuteScalar();
                    if (result != null && int.TryParse(result.ToString(), out totalGuests))
                    {
                        return totalGuests;
                    }
                }
            }

            return totalGuests; // Return 0 if no guests found
        }

        /// <summary>
        /// Populates the guest dropdown with numbers from 1 to the total number of guests.
        /// </summary>
        private void PopulateGuestDropdown(int totalGuests)
        {
            // Clear existing items in the dropdown
            ddlPeople.Items.Clear();

            // Add a default "Select" option
            ddlPeople.Items.Add(new ListItem("Select Number of People", ""));

            // Populate the dropdown with numbers from 1 to the total number of guests
            for (int i = 1; i <= totalGuests; i++)
            {
                ddlPeople.Items.Add(new ListItem(i.ToString(), i.ToString()));
            }
        }
        #endregion The Fetch the Guest Data and Display it in Dropdown End



        #region Booking Submission Start
        // Insert the Boat Booking Request Detailes in Database
        protected void btnSubmitBookingRequest_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate that the session contains user_id
                if (Session["user_id"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                // Fetch user_id from the session
                int userId = Convert.ToInt32(Session["user_id"]);

                // Fetch boat_id from the query string
                string queryBoatId = Request.QueryString["id"];
                if (string.IsNullOrEmpty(queryBoatId) || !int.TryParse(queryBoatId, out int boatId))
                {
                    lblMsg.Text = "Invalid boat ID.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Visible = true;
                    return;
                }

                // Fetch travel date
                if (string.IsNullOrEmpty(txtTravelDate.Text) || !DateTime.TryParse(txtTravelDate.Text, out DateTime travelDate))
                {
                    errorTravelDate.Text = "Invalid or missing travel date.";
                    errorTravelDate.Visible = true;
                    return;
                }

                // Fetch number of guests
                if (string.IsNullOrEmpty(ddlPeople.SelectedValue) || !int.TryParse(ddlPeople.SelectedValue, out int numberOfPeople) || numberOfPeople <= 0)
                {
                    lblMsg.Text = "Invalid number of people.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Visible = true;
                    return;
                }
                // Debugging: Log the selected value of ddlPeople
                // System.Diagnostics.Debug.WriteLine("Selected Value: " + ddlPeople.SelectedValue);




                // Fetch the enquiry/message
                string enquiry = txtMessage.Text.Trim();

                // Insert data into the database
                using (SqlConnection conn = new SqlConnection(connectionString))
                {

                    string query = @"
                INSERT INTO BoatBookingRequests (user_id, boat_id, booking_date, number_of_people, enquiry, status)
                VALUES (@UserId, @BoatId, @BookingDate, @NumberOfPeople, @Enquiry, @Status)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@BoatId", boatId);
                    cmd.Parameters.AddWithValue("@BookingDate", travelDate);
                    cmd.Parameters.AddWithValue("@NumberOfPeople", numberOfPeople);
                    cmd.Parameters.AddWithValue("@Enquiry", string.IsNullOrEmpty(enquiry) ? DBNull.Value : (object)enquiry);
                    cmd.Parameters.AddWithValue("@Status", "Pending");

                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    conn.Close();

                    if (rowsAffected > 0)
                    {

                        // Clear the dropdown selection
                        ddlPeople.SelectedIndex = 0;

                        // Clear the travel date input
                        txtTravelDate.Text = string.Empty;

                        // Clear the message box
                        txtMessage.Text = string.Empty;


                        lblMsg.Text = "Booking Request Submitted Successfully!";
                        lblMsg.CssClass = "text-success alert alert-successful";
                        lblMsg.Visible = true;
                    }
                    else
                    {
                        lblMsg.Text = "Failed to Submit Booking Request. Please Try Again.";
                        lblMsg.CssClass = "alert alert-danger";
                        lblMsg.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "An error occurred: " + ex.Message;
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Visible = true;
            }
        }
        #endregion Booking Submission End
    }
}